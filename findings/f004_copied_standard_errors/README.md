### Published evidence

[Article · p. 1423 · Table 2, column 6](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=9)

> Women respondent

# Table 2 and Table A13 use the first outcome's errors twice more

In 2_DataAnalysis.R lines 236–237 and 299–300, both calls refer to intmainfull (women activists) and both error vectors use cov3. The printed columns 4 and 6 instead need the covariance of intmainfull_m and intmainfull_mix, respectively. Lines 1287–1288 and 1350–1351 repeat this in A13. In each case both the fitted model and the covariance object need the corresponding suffix.

Run `Rscript --vanilla findings/f004_copied_standard_errors/check.R`. [All coefficients and errors](results/outcome_se.csv) use clubSandwich CR0, verified against sandwich with both finite-sample multipliers disabled. The printed error columns match the first model to three decimals in each table. The p-values use normal tails. Reusing the unrounded first model errors does not reproduce every printed p-value exactly.

* Table 2, column 6. The gender difference in mixed-group visits in open wards is −3.45 points. The SE rises from 1.1 to 3.88 points. The article prints p = .002, the copied calculation gives .001, and the outcome-specific calculation gives .374.
* Table A13, column 4. Among those who do not know the councilor, the interaction of 6.54 points has SE 3.73 points, p = .080, versus the printed 3.0 points and two stars. The published bootstrap and randomization tests already give .132 and .107.
* Table 2, column 4. The interaction becomes more precise (SE 2.53 points, p = .0023). The correction does not change any coefficient or the Table 3 regression.

These are conventional large-sample comparisons for a 17-ward sample. They isolate the model selection error. See [article and appendix](../../README.md) for the sources.

## Implications

For mixed visits the conventional p-value on the woman indicator changes from .002 to .374. The interaction conclusions at 5% survive.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/8)
