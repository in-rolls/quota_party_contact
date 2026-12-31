## Published evidence

[Article p. 1420](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=6)

> women are 11.7 percentage points less likely than men to be contacted by party activists.

[Supplement p. 4](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=4) says the supervisor “assigned each enumerator one polling station”. The survey includes 16 distinct interviewer labels. The description of a 15-person team could refer to daily staffing.

## What the check shows

Among 1,601 completed contact responses, two interviewer labels span the following range. Both appear in all 17 wards.

| Contact | Women interviewed | Below peer rate in same ward and team | Mean difference after also matching on respondent sex |
|---|---:|---:|---:|
| 10/120 (8.3%) | 91/120 | 17 of 17 | −49.9 points |
| 113/119 (95.0%) | 57/119 | 1 of 17 | +35.1 points |

The two rows were selected after examining all rates. Peer means exclude the focal interviewer. Each within-sex difference averages 32 comparable team-by-sex cells equally. Cells can be small. Field assignments, neighborhoods, composition and interviewer practices could all matter. The data cannot attribute these differences to specific people or establish misconduct.

Women report 11.66 points less contact than men overall. Comparing within ward teams gives 11.73 points. Adding interviewer indicators gives 7.52. Removing one interviewer at a time leaves the reservation interaction positive throughout (+5.88 to +10.70 points). Allowing separate gender gaps by interviewer gives +8.22 versus +7.71 points. No respondent should be dropped solely on this evidence.

## Reproduce

Run `Rscript --vanilla findings/f016_interviewer_variation/check.R`. [Script](check.R) · [All 16 aggregates, sorted without names](results/interviewers.csv). Interview-to-polling-station assignments and field audit records would help distinguish composition from measurement.

## Implications

Recorded contact varies sharply by interviewer. Removing any one leaves the interaction positive. Assignment and reporting explanations remain unresolved.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/32)
