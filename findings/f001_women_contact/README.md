### Published evidence

[Article · p. 1424 · Table 3, column 2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=10)

> 1,540 additional women get contacted in reserved constituencies.

# How many additional women does Table 3 imply?

[Page 1424, Table 3, column 2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=10) scales the interaction to 1,540 additional women per ward. Keeping the paper's illustrative 20,000 women per ward, the fitted contact rate for women rises from 51.6% to 55.4%. The difference implies **about 760 additional women**. These are projections from rounded coefficients.

Men's contact falls by 3.9 points, as the article acknowledges. Women gain 3.8 points. Together these changes narrow the gap by 7.7 points. The article's claim that the gap roughly halves holds. The bootstrap and randomization tests for the gap do not establish the precision of the women's increase.

Run `python3 reproduction/check.py` and then this check of [the extracted cells](../../reproduction/results/cells.csv). Run [check.py](check.py) with `python3 findings/f001_women_contact/check.py`.

## Implications

The gap narrows by 7.71 points. The change for women alone implies about 760 additional women reporting a visit per 20,000 women using rounded coefficients, with substantial uncertainty.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.py](check.py) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/4)
