### Published evidence

[Supplement · p. 7 · §A.5.1](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=7)

> In all tables in the appendix, standard errors are clustered at the constituency level.

# Which uncertainty intervals accompany the contact results?

The supplement, p. 7, says errors throughout the appendix are clustered at the constituency level. Run `Rscript --vanilla findings/f006_ward_clustering/check.R` with clubSandwich. [Results](results/cluster.csv) compare 48 contact standard errors at the printed three decimals.

* **48/48** match ordinary linear regression, which treats respondents as independent with equal residual variance.
* **0/48** match the paper's ward-clustered CR0 procedure used elsewhere.
* **2/48** match CR2, a small-sample adjustment included here for comparison.

The checks cover the 12 any-contact estimates in Tables A5–A10 columns 3 and 8 and 36 contact contrasts in A11–A12. In 2_DataAnalysis.R the stargazer blocks at 876–962 and 1074–1098 supply no active clustered errors. The corresponding Figure 2 fits at 536, 598 and 658 also use ordinary confint. Controlling for neighborhood averages does not force observations in each ward to be independent.

For men in reserved wards, contact is associated with a .062 increase in the non-electoral index (A10). Its ordinary SE is .025, CR0 .026 and CR2 .029. With only nine wards the CR2 test uses 7.77 degrees of freedom and gives p = .064. For women in these wards the voting SE falls from .046 to .045 under CR2. Nine of the 12 any-contact estimates still have p below .05 under CR2. This changes precision in both directions. It leaves the positive associations and the article's stated observational interpretation intact.

## Implications

All 48 printed errors match ordinary regression errors. Ward adjustments change uncertainty in both directions. The association remains observational.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/12)
