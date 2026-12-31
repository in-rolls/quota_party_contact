### Published evidence

[Article · p. 1428 · discussion of Figure A7](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=14)

> the majority of party activists (over 80%)

# Who gets credit for recruitment?

Run `Rscript --vanilla findings/f012_activist_recruitment/check.R` with the [AJPS deposit](https://doi.org/10.7910/DVN/9XPV4I) restored in the sibling repository. All 1,215 IDs, genders and parties coincide in order. [Results](results/recruitment.csv) release aggregate counts only.

APSR cites Figure A7 for over 80% crediting recruitment. In 2_DataAnalysis.R lines 1608–1636, the variable measures crediting someone for connecting the activist to the party. 930/1,215 = 76.54%. Even adding 28 positive pilot interviews gives 958/1,243 = 77.07%. The supplement p. 19 specifically mentions 28 pilots. Its party counts differ from the data by +29 AAP, −1 BJP and zero INC, so the total alone cannot identify the omitted records.

Figure A8 uses code 2 and excludes missing recruiter gender. Among those naming someone, 178/413 women (43.1%) and 49/517 men (9.5%) credit a woman. Among all respondents the shares are 33.7% and 7.1%. The [AJPS report](https://github.com/in-rolls/quota_nominations/blob/main/surveys.md) of 53% for women remains unreconciled under either pooled definition. The precise AJPS item and filters need confirmation. The comparison points in the same direction within all three parties.

## Implications

The file gives 930 of 1,215 activists crediting someone. The exact filters behind the higher reported shares remain unresolved.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/24)
