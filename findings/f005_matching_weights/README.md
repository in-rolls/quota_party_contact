### Published evidence

[Article · p. 1425 · discussion of Figure 2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=11)

> robustness is confirmed through two matching techniques

# What does the full matching check change?

Page 1425 cites full propensity score matching as a robustness check. In Tables A5–A10, columns 5 and 10, **all 12 published contact coefficients reproduce with no matching at all**, once the same complete cases are retained.

2_DataAnalysis.R lines 831–834 remove incomplete records across the entire selected data frame, including variables absent from the regression. Lines 846–854 run full matching and retrieve the matched data. Lines 864–867 use neither the weights nor the matched strata. Full matching keeps every remaining row here. The regression therefore gives exactly the same coefficients before and after matching. Changes relative to columns 3 and 8 arise from sample selection.

Run `Rscript --vanilla findings/f005_matching_weights/check.R` with MatchIt and optmatch. [Results](results/matching.csv) show each comparison and the weight range. The script checks row identity, unequal weights, exact equality of all unweighted coefficients and agreement with the printed contact estimates. The [MatchIt guide](https://kosukeimai.github.io/MatchIt/articles/estimating-effects.html) explains how to use weights.

For women in open wards the voting association falls from 7.69 to 3.01 points when weights enter the regression. In reserved wards it moves from 11.89 to 11.77 points. Every weighted estimate remains positive. These are sensitivity estimates, without matched-design inference or a causal interpretation. I used MatchIt 4.7.2 and optmatch 0.10.8. The original log lists MatchIt 4.5.3. Solver differences may affect weights. The separate Mahalanobis check is outside this comparison.

## Implications

All 12 contact coefficients reproduce without full matching on the same rows. Applying weights changes some magnitudes, especially the open-ward voting association for women.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/10)
