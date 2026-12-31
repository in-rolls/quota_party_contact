## Published evidence

[Page 1422](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=8) describes 80% power for “effects as small as 6–10.3 percentage points with binary outcomes”. [Page 1424](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=10) says “women and men have roughly the same canvassing capacity.”

## What the check shows

In Table 3 overall contact is 503/846 in reserved and 451/755 in open wards. The estimated difference is −0.28 points. A ward CR2 interval spans −6.48 to +5.92 points at 95%. The 90% interval is −5.38 to +4.82 points. At a two-sided equivalence margin of five points, the data narrowly fail the usual two one-sided tests at 5%. At six points they pass. Both margins are illustrations selected after seeing the data. The paper specifies neither. Similar reach can coexist with different numbers of activists and visits per household.

A separate planning exercise uses the actual ward and gender counts, a common baseline of 954/1,601, a two-sided 5% normal test and equal correlation for every pair of respondents in each ward. At within-ward correlations .001 and .03, 80% power requires overall changes of 7.20 and 13.42 points. For the interaction it requires 13.78 and 13.96 points. Shared ward shocks largely cancel in differences between women and men. The gender-specific groups are smaller.

These calculations do not reconstruct an undocumented planning model. Different baseline rates, covariates, gender-specific correlations and critical values change the answer. The published range should not automatically be applied to the interaction. See the [standard cluster design effect](https://www.bmj.com/content/345/bmj.e5661.full-text.print). This implementation uses the actual individual weights instead of assuming equal ward sizes.

## Reproduce

Run `Rscript --vanilla findings/f022_overall_precision/check.R` with clubSandwich. [Script](check.R) checks both contrasts against fitted regressions. [Power grid](results/precision.csv) uses probability units.

## Implications

The overall difference is −0.28 points. The 95% interval spans −6.48 to +5.92, leaving room for meaningful differences.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/44)
