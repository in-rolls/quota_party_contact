## Published evidence

[Table 1 note, p. 1422](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=8)

> missing values are coded as missing.

The individual items retain their missing codes. The two indices have all 1,664 observations. In `1_DataPrep.R` lines 117–119, summing observed answers and dividing by the full number of questions gives every omitted answer the same contribution as a zero. For example, one yes and four no answers with one blank score 1/6. Averaging answered items gives 1/5. The scoring rule deserves an explicit note.

## Consequences

Five knowledge answers are missing. For non-electoral participation, 49 respondents lack 50 answers, including 37 about meeting the councilor. The script reproduces both indices for every row.

On the 1,640 respondents reporting voting status, the change in the women-minus-men gap between open and reserved wards is as follows, in points on a 0–100 scale.

| Index | Deposited | Average answered items | Complete cases | Bounds on fixed sample |
|---|---:|---:|---:|---:|
| Knowledge | 7.21 | 7.12 | 7.39 | 7.04 to 7.37 |
| Non-electoral | 1.56 | 1.50 | 1.76 | 0.48 to 2.32 |

To maximize the contrast, set missing answers to one for women in reserved wards and men in open wards, zero elsewhere. Reverse for the minimum. These bounds cover every binary completion of missing items on those rows. They exclude sampling uncertainty and the 24 respondents without vote reports. The signs survive. This is a scoring clarification with limited impact on these comparisons.

## Reproduce

Run `Rscript --vanilla findings/f025_index_scoring/check.R`. [Script](check.R) and [results](results/scoring.csv) include Table 1 means and sex-specific changes.

## Implications

Unanswered index items contribute zero. Both gap estimates retain their signs across all binary completions on the fixed sample.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/50)
