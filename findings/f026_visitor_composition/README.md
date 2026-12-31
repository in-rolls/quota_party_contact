[Article p. 1424, Table 3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=10)

> women politicians halve the inequality in partisan contact

> 1,540 additional women get contacted in reserved constituencies.

**The observed gap roughly halves. About half of the narrowing comes from lower contact among men and half from higher contact among women. The increase for women alone is imprecisely estimated.** The clearest change for women is who visits.

## What Table 3 estimates

The rerun covers 1,601 respondents in 17 wards. [Observed counts](https://github.com/in-rolls/delhi_canvassing/blob/8d2d930/results/respondents.csv) give the same answer as the regression.

| Respondents | Open wards | Reserved wards | Difference |
|---|---:|---:|---:|
| Men | 265/394 (67.26%) | 275/434 (63.36%) | −3.89 pp |
| Women | 186/361 (51.52%) | 228/412 (55.34%) | +3.82 pp |
| Men minus women | 15.74 pp | 8.02 pp | −7.71 pp |

Differences use unrounded rates. These compare different wards. They do not track individuals gaining or losing contact.

Table 3 reproduces with an intercept of .673, Reserved −.039 (SE .021), Woman −.157 and Reserved × Woman +.077 (SE .037). The interaction measures how much the two changes differ. For women, add the reservation coefficient and the interaction. Including their covariance gives **+.0382, SE .0439, z = .87**.

Multiplying .077 by 20,000 yields 1,540. Applying the same scale to the change for women yields about **760** using rounded coefficients (763 unrounded). The approximate normal 95% interval runs from 959 fewer to 2,486 more women. This illustration assumes the sample rates apply to 20,000 women voters. With only 17 wards, the [ward bootstrap](https://github.com/in-rolls/delhi_canvassing/pull/48) gives p = .437 for women and .065 for the gap. The estimates allow both a meaningful increase and a decline for women.

## Who visited women?

| Reported visitors | Open | Reserved | Change in points | Ward SE in points |
|---|---:|---:|---:|---:|
| Women only | 6.37% | 15.53% | +9.16 | 2.15 |
| Men only | 14.68% | 6.07% | −8.61 | 3.54 |
| Mixed group | 28.53% | 31.55% | +3.02 | 4.76 |
| Composition not recalled | 1.94% | 2.18% | +0.25 | 1.00 |
| **Any visit** | **51.52%** | **55.34%** | **+3.82** | **4.39** |

The last visitor category accounts for 7 women in open wards and 9 in reserved wards. Including it reconciles the components to total visits before rounding. The [Hindi question](https://github.com/in-rolls/delhi_canvassing/pull/46) includes visits to the home.

## A separate Table 2 reporting error

[Table 2, p. 1423](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=9) columns 4 and 6 reuse the women-activist model's standard errors. The mixed-group interaction SE is .046 rather than the printed .028. Neither affected interaction changes its classification at 5%. One other coefficient does. For the women-versus-men difference in mixed visits in open wards, the printed p = .002 becomes .374 using the outcome-specific covariance and normal reference distribution. [Code and row-by-row checks](https://github.com/in-rolls/delhi_canvassing/pull/8). This error leaves Table 3 intact.

## Reproduce

Run `Rscript --vanilla reproduction/contact.R` and `Rscript --vanilla findings/f026_visitor_composition/check.R` with the [deposited files](https://doi.org/10.7910/DVN/CLYDWU). The [script](check.R) checks each respondent's categories against any visit and each estimated change against raw proportions. [Results](results/reach.csv) use ward-clustered CR0 standard errors, matching the paper's conventional calculation.

## Implications

Among women, visits from women-only groups rise 9.16 points, while those from men-only groups fall 8.61. Mixed and unremembered groups complete the accounting.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/52)
