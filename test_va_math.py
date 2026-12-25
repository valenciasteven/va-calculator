"""Run with: python3 -m unittest -v"""

import json
import random
import re
import shutil
import subprocess
import unittest
from pathlib import Path

from va_math import (add_bilateral_factor, calculate, combine, combine_all,
                     monthly_pay, round_to_ten)

HERE = Path(__file__).parent


class RegulationExamples(unittest.TestCase):
    """Worked examples published in 38 CFR 4.25, 4.26 and 88 FR 22914."""

    def test_4_25(self):
        self.assertEqual(combine(60, 30), 72)
        self.assertEqual(combine_all([50, 30]), 65)
        self.assertEqual(round_to_ten(65), 70)
        self.assertEqual(combine_all([40, 20]), 52)
        self.assertEqual(round_to_ten(52), 50)
        self.assertEqual(combine_all([60, 40, 20]), 81)
        self.assertEqual(round_to_ten(81), 80)

    def test_4_26(self):
        r = calculate([("back", 60), ("other", 20), ("left_leg", 10), ("right_leg", 10)])
        self.assertEqual(add_bilateral_factor(combine(10, 10)), 21)
        self.assertEqual((r["combined"], r["rating"]), (74, 70))

    def test_federal_register_exception(self):
        self.assertEqual(round_to_ten(combine(93, 21)), 90)
        self.assertEqual(round_to_ten(combine(combine(93, 10), 10)), 100)
        self.assertEqual(round_to_ten(combine(92, 31)), 90)
        self.assertEqual(round_to_ten(combine(combine(92, 20), 10)), 100)


class Rules(unittest.TestCase):
    def test_one_side_only_gets_no_factor(self):
        self.assertEqual(calculate([("left_leg", 10), ("left_leg", 10)])["combined"], 19)

    def test_arm_and_leg_are_not_a_pair(self):
        self.assertEqual(calculate([("left_leg", 10), ("right_arm", 10)])["bilateral"], [])

    def test_zero_percent_does_not_make_a_pair(self):
        self.assertEqual(calculate([("left_leg", 10), ("right_leg", 0)])["bilateral"], [])

    def test_third_limb_stays_out(self):
        r = calculate([("left_leg", 10), ("right_leg", 10), ("left_arm", 30)])
        self.assertEqual(len(r["bilateral"]), 2)

    def test_exception_never_lowers_a_rating(self):
        rng = random.Random(1)
        for _ in range(2000):
            r = calculate(random_case(rng))
            self.assertGreaterEqual(r["rating"], r["standard_rating"])

    def test_pay(self):
        self.assertEqual(monthly_pay(0), 0)
        self.assertEqual(monthly_pay(20, spouse=True), 369.50)
        self.assertEqual(monthly_pay(70, spouse=True, children=3), 2148.55 + 158)
        self.assertEqual(monthly_pay(100), 4080.37)


def random_case(rng):
    places = ["left_arm", "right_arm", "left_leg", "right_leg",
              "left_muscle", "right_muscle", "body", "body"]
    return [(rng.choice(places), rng.choice([0, 10, 10, 10, 20, 20, 30, 40, 50, 60, 70]))
            for _ in range(rng.randint(1, 9))]


@unittest.skipUnless(shutil.which("node") and (HERE / "index.html").exists(),
                     "needs Node.js and index.html")
class PageMatchesPython(unittest.TestCase):
    """The web page has its own copy of the math. Prove it gives the same answers."""

    def test_same_answers(self):
        html = (HERE / "index.html").read_text()
        engine = re.search(r'<script id="engine">(.*?)</script>', html, re.S).group(1)
        rng = random.Random(7)
        cases = []
        for _ in range(3000):
            cases.append({"c": random_case(rng), "d": {
                "spouse": rng.random() < .5, "parents": rng.randint(0, 2),
                "children": rng.randint(0, 4), "school_children": rng.randint(0, 3),
                "spouse_aid": rng.random() < .5}})
        script = engine + """
const cases=JSON.parse(require('fs').readFileSync(0,'utf8'));
console.log(JSON.stringify({rates:RATES,out:cases.map(({c,d})=>{
 const r=calculate(c.map(([place,rating])=>({place,rating})));
 return [r.combined,r.rating,r.standard,r.bilateral.length,r.removed.length,monthlyPay(r.rating,d)]})}))"""
        run = subprocess.run(["node", "-e", script], input=json.dumps(cases),
                             capture_output=True, text=True, check=True)
        page = json.loads(run.stdout)
        self.assertEqual(page["rates"], json.loads((HERE / "rates_2027.json").read_text()))
        for case, got in zip(cases, page["out"], strict=True):
            r = calculate(case["c"])
            want = [r["combined"], r["rating"], r["standard_rating"],
                    len(r["bilateral"]), len(r["removed"]),
                    monthly_pay(r["rating"], **case["d"])]
            self.assertEqual(got, want, case)


if __name__ == "__main__":
    unittest.main()
