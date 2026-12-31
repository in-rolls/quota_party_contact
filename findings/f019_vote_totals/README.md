## Published evidence

[Article p. 1421](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=7) describes turnout as differing by “less than 2 percentage points”. This check concerns the municipal file used for administrative comparisons. It does not overturn that aggregate claim.

## What the check shows

Five of 816 ward-years have fewer recorded voters than the top two candidates' votes combined. For the two 2017 cases the commission independently confirms the candidate totals.

| Ward | Official top two | Recorded voters | Shortfall |
|---|---:|---:|---:|
| [Vikaspuri 020-S, p. 2](https://sec.delhi.gov.in/sites/default/files/SEC/generic_multiple_files/winner-runner_up-south.pdf#page=2) | 12,855 + 12,538 | 17,117 | 8,276 |
| [Karampura 099-N, p. 6](https://sec.delhi.gov.in/sites/default/files/SEC/generic_multiple_files/winner-runner_up.pdf#page=6) | 11,101 + 8,525 | 17,985 | 1,641 |

Karampura also has 33,970 votes against an electorate of 29,247. Neither ward is one of the 17 survey sites. The other three cases are in 2007 and still need external confirmation. Across the full file the turnout and election totals differ by over 100 in 98 wards in 2007, none in 2012 and 21 in 2017. This broader threshold is descriptive. Differences in vote definitions or reporting dates may account for some cases.

Do not infer corrected sex-specific counts from candidate returns. The original ward turnout statements and the join keys are needed. The same municipal CSV appears byte-for-byte in the local AJPS input collection.

## Reproduce

Run `Rscript --vanilla findings/f019_vote_totals/check.R`. [Script](check.R) checks the two named pairs against the commission values. [Five flagged records](results/election_totals.csv).

## Implications

Five ward-years have fewer voters than votes for the top two. Neither flagged 2017 ward enters the survey. The source of the discrepancy remains open.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/38)
