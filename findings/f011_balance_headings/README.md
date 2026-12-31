### Published evidence

[Supplement · p. 2 · Table A2, first two headings](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=2)

> Reserved 2017

# Table A2 has the two headers reversed

The intercept of the regression on res2017 is the open-ward mean. The code returns that mean first and the reserved mean second, then assigns the opposite headers (2_DataAnalysis.R, lines 1939–1977, 2026). Run `Rscript --vanilla findings/f011_balance_headings/check.R` to compute [group means](results/balance.csv) directly.

The 680 open-ward respondents average 36.946 years and the 769 reserved-ward respondents average 36.103. The printed difference of −.843 is the correct reserved minus open contrast. Reordering the means leaves the test unchanged.

## Implications

Open and reserved means are reversed in the headings. The reported difference and test survive.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/22)
