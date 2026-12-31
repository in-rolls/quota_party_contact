### Published evidence

[Supplement · p. 8 · Table A4, column 4](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=8)

> RI p-values

# Do the adjusted tests use the displayed controls?

The adjusted interaction regressions in 2_DataAnalysis.R lines 174, 239, 302 and 415 include as.factor(casterel2). The randomization tests at 213–214, 278–279, 341–342 and 464–465 omit it from both nested models. This changes the tested statistic even on the same 1,466 respondents.

Run `Rscript --vanilla findings/f009_randomization_controls/check.R`. [Results](results/ri.csv) compare all four outcomes with and without that factor. I fixed nine reserved wards and enumerated all 24,310 assignments instead of simulating 1,000. For each outcome I subtract the observed mean difference times actual reservation, following the script's constant-effect hypothesis. Adding that constant times each simulated reservation back cannot change the interaction F statistic because both models contain reservation. The script checks the observed F against the squared interaction t statistic.

The upper-tail F fraction for contact by men changes from .071 to .085. For any contact it changes from .085 to .082. Neither comparison crosses .05. This isolates a coding inconsistency, with limited consequences here.

This calculation uses an illustrative exchangeable-ward design. The sample was drawn conditional on status, and the city assigned status from ordered lists. Neither uniform reassignment nor the plug-in constant effect follows automatically from that process. The fractions are not exact tests for the actual assignment rule, and do not reproduce the software's default tail convention.

## Implications

Matching the controls changes the illustrative interaction test for any contact from .085 to .082. Neither crosses .05.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/18)
