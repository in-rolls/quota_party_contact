## Published evidence

[Article p. 1420](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=6)

> In the last municipal elections in 2017, did any party activist visit you personally?

[Deposited Hindi survey](https://doi.org/10.7910/DVN/CLYDWU), OriginalHindiSurvey.html, p_yn_mcd_visit

> पिछले, 2017 में हुए, दिल्ली MCD चुनाव में कोई पार्टी कार्यकर्ता आपके पास या आपके घर आए थे?

My translation is “In the last Delhi MCD election, held in 2017, did any party worker come to you or to your home?” The phrase “या आपके घर” expressly includes the home. The response categories identify the visitors' gender composition. They do not separately establish who in the household spoke with them. A visit to the home may well involve the respondent. The frequency of home-only reports is unknown.

## What the check shows

Under the recorded visit definition, 228/412 women report a visit in reserved wards and 186/361 in open wards. If only the first group had home-only reports, recoding 16 of its 228 positive responses would eliminate the +3.82-point increase for women. It would take 32 to eliminate the +7.71-point interaction. These deliberately one-sided thresholds are not estimates of error. Equal proportional recoding of positive responses everywhere preserves both signs unless every positive is removed.

Separately, allow the 63 missing answers to be either yes or no with all observed responses fixed. The full-sample bounds are −0.19 to +7.48 points for women and −0.37 to +14.78 points for gap narrowing. These are extreme missing-data bounds, not sampling intervals. The data would need nearly the worst possible assignment to reverse the sign from missingness alone.

## Reproduce

Run `Rscript --vanilla findings/f023_home_visits/check.R`. The [script](check.R) locates the question in the Hindi file and rebuilds the [four groups](results/personal.csv) from raw labels. It checks the minimum integer changes on either side of each threshold.

## Implications

The Hindi item includes visits to the home. It cannot establish how many respondents personally met a visitor.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/46)
