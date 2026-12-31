### Published evidence

[Article · p. 1423 · Table 2, column 4](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=9)

> women citizens in reserved constituencies relative to men citizens in non-reserved constituencies are 7.7 percentage points more likely to be contacted by men activists.

# Which contact rates differ by 7.7 points?

[Page 1423, Table 2, column 4](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=9) compares women in reserved wards with men in non-reserved wards in its discussion of contact by men activists. For those groups, the fitted rates are 6.1% and 27.2%. The difference is **−21.1 percentage points**. Directly summing the three relevant coefficients gives −16.3 − 12.5 + 7.7 = −21.1.

The positive 7.7-point interaction has a different interpretation. Contact by men activists falls less for women (−8.6 points) than for men (−16.3 points). The gap narrows. The interaction's p-value applies to that narrowing.

Run `python3 reproduction/check.py` followed by this check of [the extracted cells](../../reproduction/results/cells.csv). Run [check.py](check.py) with `python3 findings/f002_male_activist_contrast/check.py`.

## Implications

Women in reserved wards report 21.1 points less contact from men-only groups than men in open wards. The positive 7.7 points measures the change in the gap.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.py](check.py) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/5)
