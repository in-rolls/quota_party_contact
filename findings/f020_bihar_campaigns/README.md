## Published evidence

[Article p. 1426, discussion of Bihar](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=12)

> it also shows no negative impact of male capture of reserved seats as far as use of women in campaigns is concerned.

[Figure A13, p. 25](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=25) gives “mukhiya incumbents (N=753) and sarpanch candidates (N=1153)”. The file contains 734 and 1,153 distinct records respectively. The first difference of 19 remains unresolved. Of 1,887 records, 325 have no campaign answer. The graph uses 1,562 responses because table() at line 1746 omits missing values.

## What the check shows

The category combines gender-balanced and mostly-women campaigns. Women respondents report this category slightly more often than male proxies in both Bihar groups.

| Sample | Women | Male proxies | Difference |
|---|---:|---:|---:|
| Bihar, mukhiya | 64/80 | 226/309 | +6.86 points |
| Bihar, sarpanch | 63/91 | 216/320 | +1.73 points |
| Bihar, pooled | 127/171 | 442/629 | +4.00 points |
| Delhi Figure 3 | 18/30 | 5/12 | +18.33 points |

Assigning all missing answers in the deposited records first against and then in favor of the difference gives −12.23 to +18.13 points in Bihar and +3.85 to +28.21 in Delhi. These are missing-answer bounds, not confidence intervals. The 19 unexplained records are outside the calculation. A descriptive two-sided Fisher comparison among answerers gives p = .342 in Bihar and .323 in Delhi under independence. This does not test equivalence or a difference across states. Survey selection and the identity of the person answering also differ. The evidence supports a smaller observed contrast in Bihar and cannot identify the causal effect of proxy control.

## Reproduce

Run `Rscript --vanilla findings/f020_bihar_campaigns/check.R` with haven. [Script](check.R) · [Counts and bounds](results/campaign.csv).

## Implications

The Bihar graph uses 1,562 responses. Missing answers allow either direction of the comparison. The caption count still needs reconciliation.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/40)
