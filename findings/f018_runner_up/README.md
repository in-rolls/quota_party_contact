## Published evidence

[Supplement p. 20, Table A17](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=20)

> Standardized margin of victory

The estimate is +.061. The [Delhi election commission, p. 2](https://sec.delhi.gov.in/sites/default/files/SEC/generic_multiple_files/winner-runner_up_1.pdf#page=2) lists 12,963 for Gunjan Gupta and 6,401 for Mayura Jain in 018-E. The official margin is 6,562 votes.

## What the check shows

Only one of 816 municipal rows has votes3 greater than votes2. The file assigns second place to 2,809 votes and third place to 6,401. Using the deposited 23,057 denominator, the margin falls from 44.04 to 28.46 points. Holding the model fixed and restandardizing the regressor changes the margin slope from .0613 to .0521. The numeric gender slope moves from .02465 to .02439. Its direction is discussed separately in [PR 26](https://github.com/in-rolls/delhi_canvassing/pull/26).

The same margin occurs on three complete female candidacies in AJPS Appendix A6. The major-party slopes change by less than .005 percentage points each. This correction does not affect the central contact regression.

## Reproduce

Run `Rscript --vanilla findings/f018_runner_up/check.R` with haven and the sibling [AJPS data](https://doi.org/10.7910/DVN/9XPV4I) restored. [Script](check.R) checks the unique match on margin, winner share and region in the anonymized APSR file. [Before and after](results/margin.csv) use the original denominators. The SEC PDF matches Git blob d056b210bd4a2548711a065a0b4e765680cbd7cd.

## Implications

Correcting the runner-up reduces the A17 margin coefficient from .0613 to .0521. The gender coefficient barely moves.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/36)
