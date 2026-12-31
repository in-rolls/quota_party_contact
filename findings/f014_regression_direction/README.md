### Published evidence

[Supplement · p. 1 · Table A1 heading](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=1)

> Dependent variable: Reserved for women in 2012

# Which variable is on the left in A1?

The heading and note identify 2012 reservation as the dependent variable. In the Stata file lines 96–110 the first eight models instead regress 2007 outcomes on the 2012 indicator. Column 9 has the stated direction. Run `Rscript --vanilla findings/f014_regression_direction/check.R` for [both slopes](results/direction.csv).

The −.587 in column 4 is a difference in prior candidate counts. Reading it as a probability response per candidate would change its units and magnitude. Comparing pre-treatment means across groups is reasonable for balance. The heading and note need clarification. The table covers 2007 and 2012, so its direct evidentiary scope is earlier than the 2017 survey.

## Implications

Eight balance slopes compare prior outcomes across later reservation groups. Reading them as changes in reservation probability changes their units.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/28)
