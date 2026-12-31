## Published evidence

[Supplement p. 17, Table A16](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=17)

> Amongst men respondents

| Reserved 2017 vs open | Estimate | Printed SE | Own model ward SE |
|---|---:|---:|---:|
| Knowledge index | −.037 | .025 | .035 |
| Voted in local elections | −.042 | .026 | .032 |
| Non-electoral participation index | −.029 | .021 | .011 |

## What the check shows

In 2_DataAnalysis.R lines 1459–1469 the correct objects end in `_men`. The table call at line 1517 passes `robust_se1_m`, `robust_se2_m`, and `robust_se3_m`. Those objects still contain the unadjusted and adjusted men-activist fits and the women-activist interaction model from lines 1221–1223 and 1278–1288. Those samples have 1,217 or 1,094 people. Table A16 has 851 men.

All three slope errors and all three intercept errors reproduce from the old objects. None reproduces from the A16 models. In contrast all six A15 errors reproduce from the intended models for 789 women. Use the three `_men` vectors in the table call. The error affects precision in both directions. The separately calculated bootstrap and randomization rows already report p = .028 and .031 for the non-electoral result. The point estimates do not change.

## Reproduce

Run `python3 reproduction/check.py` and `Rscript --vanilla findings/f015_men_participation_errors/check.R` with clubSandwich and sandwich. [Script](check.R) checks the published coefficients and verifies the intended CR0 errors using two packages. [All twelve comparisons](results/a16.csv).

## Implications

All six A16 standard errors trace to other models. The non-electoral slope’s standard error falls from .021 to .011.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/30)
