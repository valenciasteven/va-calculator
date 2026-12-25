"""VA combined disability rating calculator.

Rules used:
  38 CFR 4.25  how ratings combine, and rounding to the nearest 10 at the end
  38 CFR 4.26  the bilateral factor, including the 2023 exception in 4.26(d)

Try it:
  python3 va_math.py back:60 other:20 left_leg:10 right_leg:10
"""

import json
import sys
from itertools import product
from pathlib import Path

# Each body location that can count as one half of a pair, and its other half.
PAIRS = {
    "left_arm": "right_arm",
    "right_arm": "left_arm",
    "left_leg": "right_leg",
    "right_leg": "left_leg",
    "left_muscle": "right_muscle",
    "right_muscle": "left_muscle",
}


def combine(a, b):
    """Combine two whole-number ratings the way VA's Table I does.

    b is taken from what is left after a. 60 and 30: 40 is left,
    30% of 40 is 12, so the result is 72. Halves round up.
    Whole-number math avoids decimal surprises such as 0.1 + 0.2.
    """
    return (100 * a + (100 - a) * b + 50) // 100


def combine_all(ratings):
    """Combine a list of ratings, highest first."""
    total = 0
    for rating in sorted(ratings, reverse=True):
        total = combine(total, rating)
    return total


def add_bilateral_factor(value):
    """Add (not combine) 10 percent of the value. 19 becomes 20.9, then 21."""
    return min(100, (11 * value + 5) // 10)


def round_to_ten(value):
    """Final step only. A value ending in 5 or more goes up."""
    return min(100, (value + 5) // 10 * 10)


def split_bilateral(conditions):
    """Split conditions into (bilateral, everything else).

    A condition is bilateral only if the opposite limb also has a
    rating of 10 percent or more.
    """
    places = {place for place, _ in conditions}
    bilateral = [c for c in conditions if PAIRS.get(c[0]) in places]
    others = [c for c in conditions if PAIRS.get(c[0]) not in places]
    return bilateral, others


def _score(bilateral, others):
    ratings = [rating for _, rating in others]
    if bilateral:
        group = combine_all([rating for _, rating in bilateral])
        ratings.append(add_bilateral_factor(group))
    return combine_all(ratings)


def calculate(conditions):
    """Rate a list of (location, percent) pairs.

    Returns a dict with the exact combined value, the final rating, and which
    conditions were in the bilateral factor or removed from it.
    """
    for place, rating in conditions:
        if rating not in range(0, 101, 10):
            raise ValueError(f"{place}: {rating} is not a VA rating (0 to 100, in tens)")

    # A 0 percent rating is service connected but adds nothing to the math.
    active = [c for c in conditions if c[1] > 0]
    bilateral, others = split_bilateral(active)

    standard = _score(bilateral, others)
    best = {
        "combined": standard,
        "rating": round_to_ten(standard),
        "bilateral": bilateral,
        "removed": [],
        "others": others,
        "standard_rating": round_to_ten(standard),
    }

    # 4.26(d): if leaving some limbs out of the factor gives a higher rating,
    # VA must do that. Try every way of leaving some out. Identical conditions
    # are counted together, which keeps the number of tries small.
    if bilateral and best["rating"] < 100:
        kinds = sorted(set(bilateral))
        counts = [bilateral.count(kind) for kind in kinds]
        for keep in product(*(range(n + 1) for n in counts)):
            kept, removed = [], []
            for kind, n, k in zip(kinds, counts, keep):
                kept += [kind] * k
                removed += [kind] * (n - k)
            if split_bilateral(kept)[1]:
                continue  # someone lost their other half, so not a valid group
            combined = _score(kept, others + removed)
            rating = round_to_ten(combined)
            better = (rating, -len(removed), combined)
            current = (best["rating"], -len(best["removed"]), best["combined"])
            if better > current:
                best.update(combined=combined, rating=rating,
                            bilateral=kept, removed=removed)
    return best


def monthly_pay(rating, spouse=False, parents=0, children=0, school_children=0,
                spouse_aid=False, rates=None):
    """Monthly payment. Dependents only count at 30 percent and above."""
    if rates is None:
        rates = json.loads(Path(__file__).with_name("rates_2027.json").read_text())
    if rating < 10:
        return 0.0
    if rating < 30:
        return rates["flat"][str(rating)]
    col = rates["columns"].index(rating)
    kids = children + school_children
    parts = []
    if kids:
        parts.append("child")
    if spouse:
        parts.append("spouse")
    if parents:
        parts.append(f"{parents}parent")
    pay = rates["base"]["+".join(parts) or "alone"][col]
    # The base rate already covers the first child.
    if children:
        children -= 1
    elif school_children:
        school_children -= 1
    pay += children * rates["extra_child_under_18"][col]
    pay += school_children * rates["extra_child_in_school"][col]
    if spouse and spouse_aid:
        pay += rates["spouse_aid_attendance"][col]
    return round(pay, 2)


def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return
    conditions = []
    for arg in sys.argv[1:]:
        place, _, rating = arg.rpartition(":")
        if not place or not rating.isdigit():
            sys.exit(f"Write each condition as location:percent, not {arg!r}")
        conditions.append((place, int(rating)))
    try:
        result = calculate(conditions)
    except ValueError as error:
        sys.exit(str(error))
    print(f"Combined value: {result['combined']}")
    print(f"VA rating:      {result['rating']}%")
    print(f"In the bilateral factor: {result['bilateral'] or 'nothing'}")
    if result["removed"]:
        print(f"Left out under 4.26(d):  {result['removed']} "
              f"(would have been {result['standard_rating']}%)")
    print(f"Monthly pay, no dependents: ${monthly_pay(result['rating']):,.2f}")


if __name__ == "__main__":
    main()
