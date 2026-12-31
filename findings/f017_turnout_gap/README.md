## Published evidence

[Table 1, p. 1422](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=8) reports “Voted in municipal elections” as .698 for men and .643 for women. [Page 1421](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=7) describes the administrative gap as “less than 2 percentage points”.

| Population in the same 17 wards | Men | Women | Men minus women |
|---|---:|---:|---:|
| Survey respondents | 594/851 | 507/789 | 5.54 points |
| Registered electorate in municipal file | 261,969/462,375 | 212,231/374,815 | 0.03 points |
| Municipal rates weighted to survey ward mix separately by sex | 56.74% | 56.78% | −0.05 points |

## What the check shows

The article acknowledges the small administrative gap. Reported turnout exceeds administrative turnout for men in 15 wards and women in 14. The two populations differ. [Supplement p. 4](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=4) describes eligibility at interview, including phone access and residence. Eligibility does not require registration in 2017. Selection, eligibility and recall could all contribute. These totals cannot establish individual misreporting or calibrate the contact effect.

The check uses the sex-specific voter and electorate columns. In two sampled wards the separate election-results total differs from the turnout total by over 100. Excluding both gives 70.61% vs 66.05% in the survey and 57.29% vs 57.06% administratively. With exact agreement only five wards remain and the survey gap reverses. The levels remain higher in the survey.

For context, [page 1420](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=6) reports “close to 7 million” contacts. Multiplying 954/1,601 by the file's 13,377,895 registered electors gives 7.97 million. That arithmetic is illustrative. No citywide contact count follows directly from the selected wards.

## Reproduce

Run `Rscript --vanilla findings/f017_turnout_gap/check.R` with readxl. [Script](check.R) matches the survey workbook's selected wards by corporation and number, excluding the pilot. [34 ward-by-sex cells](results/turnout.csv) include both denominators and the total-vote discrepancy.

## Implications

The reported turnout gap is 5.54 points versus 0.03 in the corresponding municipal counts. These populations differ and the comparison cannot establish misreporting.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/34)
