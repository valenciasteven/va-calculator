# VA disability calculator

Works out a combined VA disability rating, including the bilateral factor, and the monthly payment.

- `index.html`: the calculator. Open it in any browser.
- `va_math.py`: the same math in Python, usable from Terminal.
- `rates_2027.json`: VA pay rates effective December 1, 2026.
- `test_va_math.py`: checks the math against the examples in the regulations, and checks that the page and the Python code agree.
- `page.tpl` and `build.py`: the page's source. Edit `page.tpl`, then run `python3 build.py`.

## Try it

```
python3 va_math.py back:60 other:20 left_leg:10 right_leg:10
python3 -m unittest
```

The test that compares the page with Python needs Node.js. It is skipped without it.

## Rules

- [38 CFR 4.25](https://www.law.cornell.edu/cfr/text/38/4.25): how ratings combine.
- [38 CFR 4.26](https://www.law.cornell.edu/cfr/text/38/4.26): the bilateral factor, and the exception in 4.26(d).

## Choices to know about

- If both legs and only one arm are rated, only the legs get the factor. This is my reading of 4.26(c).
- The first child is paid at the "1 child" rate even if that child is 18 to 23 and in school.
- Not covered: special monthly compensation, TDIU, the amputation rule, payment offsets.

This is an estimate, not a VA decision.
