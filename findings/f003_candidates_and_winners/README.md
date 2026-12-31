### Published evidence

[Article · p. 1421 · discussion of equation 2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=7)

> only five women ran as major-party nominees.

# Candidates and winners in Delhi in 2017

[Page 1421](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=7) says five women ran for major parties in 134 wards without a women's quota. The [candidate rows](results/ward_candidates.csv) show **19 women in 18 wards, of whom five won**. AAP had six women and one winner, BJP two and two, and INC eleven and two. Ward 19-E illustrates why the units matter. Aparna Goel (BJP) won with 10,124 votes. Geeta Sharma (INC) finished third with 5,537. Both ran.

The 134 include wards reserved for Scheduled Castes but open to both sexes. Excluding those leaves 16 women candidates. Five matches the winner count. That coincidence does not establish how the article obtained its number.

The paper also describes universal nominations. The final results show AAP in 272 wards, BJP in 267 and INC in 271. [PTI](https://www.business-standard.com/article/pti-stories/mcd-polls-counting-of-votes-begins-117042600145_1.html) corroborates the coverage counts. [IANS](https://www.business-standard.com/article/news-ians/bjp-to-support-independents-in-five-mcd-wards-117041101024_1.html) reports rejected nominations. Parties can file papers without reaching the final ballot.

The local release draws on Goyal's municipal records. This is an internal comparison. Independent validation would match all rows against the [Delhi election commission lists](https://sec.delhi.gov.in/sec/list-contesting-candidates). The citywide count does not show which of the 17 survey wards had women on the ballot or how the contact estimates change.

With pandas, pyarrow and the sibling election repository, run

```sh
mkdir -p data
git -C ../local_elections_delhi show 0065924c91bde440e8e6eeeee3f2266dc84fac7c:data/release/2017/candidates.parquet > data/2017.parquet
python3 findings/f003_candidates_and_winners/check.py
```

## Does the difference matter in the survey?

Run `Rscript --vanilla findings/f003_candidates_and_winners/check.R` after the ballot check with analysissurveydata.RDS and Municipal_TurnoutMappingResData.csv in data/deposit/. Matching the 17 survey names and 2017 reservation status resolves the two wards named Ram Nagar. The status is used to match them, so this cannot independently validate its coding.

One of the eight wards open to both sexes had a major-party woman on the ballot. In Nand Nagri (32-E), KR. Rinku won for INC. This is consistent with correct quota coding. A ward without a women's quota can elect a woman.

[Each row](results/omit_ward.csv) identifies the ward left out, followed by the remaining sample size and estimated changes in probability. Excluding Nand Nagri removes 101 interviews. The change for women rises from 3.82 to 4.84 points. The narrowing of the gap barely moves, from 7.71 to 7.67 points. Across all 17 omissions the change for women ranges from 0.82 to 6.30 points and the gap narrows by 5.86 to 9.98 points. Every estimate retains its sign. These are influence checks. The full sample remains the relevant comparison for quota assignment.

The APSR file Municipal_TurnoutMappingResData.csv supplies a direct cross-check. The field female_mrpartycand matches the three-party candidate count in every open ward (116 zero, 17 one, one two). A different field, female_mpartycand, totals 30. The match is specific to the former field. These compilations may share underlying records.

## Implications

Across 134 open wards, 19 women ran and five won for the three parties. Dropping the sampled ward with a woman winner barely changes the estimated gap.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.py](check.py) · [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/6)
