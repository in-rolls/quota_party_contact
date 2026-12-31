### Published evidence

[Supplement · p. 20 · Table A17](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=20)

> Female

# The response-rate comparison in Table A17

Run `Rscript --vanilla findings/f013_gender_reference/check.R` with haven and sandwich. The do-file labels gender1 as Female at line 23, but line 27 enters a numeric regressor with F = 1 and M = 2. The slope therefore measures men minus women. The [female indicator](results/response.csv) yields −.025 instead of +.025. The robust SE and all fitted probabilities are unchanged. This does not alter the conclusion that the data show little evidence of differential response by gender.

## Implications

Recoding the A17 predictor as a female indicator reverses its sign while preserving fitted values.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/26)
