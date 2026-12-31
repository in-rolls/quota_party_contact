## Published evidence

[Supplement p. 15, §A.6.1](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=15) says political participation questions were asked “10-15 minutes ahead of partisan contact questions” and argues that earlier answers were unlikely to be salient.

## What the check shows

The English baseline sheet and the Hindi form in the [deposit](https://doi.org/10.7910/DVN/CLYDWU) agree on the order.

| Workbook row | Question |
|---|---|
| 126 | “Have you ever personally met or interacted with your MCD councillor?” |
| 127 | “Did you vote in last Delhi MCD elections in 2017?” |
| 128 | “In the last MCD elections in 2017, did any party worker visit you?” |

The four activism items and complaint question do occur earlier, at rows 48–51 and 83. The wording “ever” also leaves open whether the interaction with the councilor preceded the election. The forms document sequence, not elapsed time or actual field deviations. They cannot show whether one answer changed another.

I repeated the [Figure 2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=11) regressions with the five earlier items alone. The published six-item association among women in reserved wards falls from .0587 to .0394 (ward CR2 SE .0234, p = .133). In open wards it falls from .0578 to .0468 (SE .0210, p = .063). All four sex-by-reservation associations remain positive. The shorter index measures a different set of activities. The change cannot be attributed to order alone.

## Reproduce

Run `Rscript --vanilla findings/f021_question_order/check.R` with readxl and clubSandwich. The [script](check.R) checks item ordering, keeps the original missing-item scoring and verifies both the index and slope decomposition. [All estimates](results/order.csv).

## Implications

Both forms put voting immediately before contact. The forms establish order but cannot establish elapsed time or recall bias.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/42)
