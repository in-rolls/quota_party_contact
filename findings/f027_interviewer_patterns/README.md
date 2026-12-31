# Do a few interviewers account for the narrowing in contact?

[Supplement p. 4](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=4) says the supervisor “assigned each enumerator one polling station.” Table 3 compares gender gaps in reported party contact across wards.

**The estimated narrowing stays positive in all 560 ways to leave out three of the 16 interviewers.** The size ranges from 1.95 to 16.50 percentage points, with a median of 7.61. These are overlapping subsets of the same survey. The range describes sensitivity and carries no confidence level.

| Interviews retained | Contact responses | Change for women | Change for men | Narrowing | Ward SE |
|---|---:|---:|---:|---:|---:|
| All | 1,601 | +3.82 | −3.89 | 7.71 | 3.74 |
| Omit the three identified by the 33-item comparison | 1,265 | +3.43 | −3.34 | 6.78 | 3.24 |
| Omit the two identified from background items alone | 1,376 | +4.64 | −2.17 | 6.80 | 3.40 |

All changes are reserved minus open, in percentage points. SE is the conventional ward-clustered standard error of the narrowing, without a small-sample adjustment. It treats each selected sample as fixed. [Estimates](results/sensitivity.csv) · [All triple omissions summarized](results/subsets.csv)

## How similar are the responses?

We adapted the [Pakistan endorsement example](https://github.com/finite-sample/interviewer-checks/blob/452cb1ca0561418caca2e7e71d8daddd8d85a359/examples/blair_pakistan.py). The Delhi data provide no start and end times. Quotas apply to wards, so we did not shuffle treatment among respondents.

* **Response similarity.** Group 1,664 interviews into 102 cells by ward, supervisor and respondent sex. For each interview, find the closest match among the same interviewer’s other interviews in that cell. Score agreement on jointly answered questions, requiring at least half. Shuffle interviewer labels 9,999 times within cells, preserving caseloads. Across 33 coded items excluding contact, average agreement with the closest match exceeded the shuffled average by 1.10 points (p = .0001). Three interviewers exceeded the 5% threshold after Bonferroni adjustment across 16 labels. For the largest excess, agreement was 67.67% versus 63.46% expected. [All 16 comparisons](results/similarity.csv)
* **Background and politics.** Two labels stood out on the first 17 items covering respondent and household characteristics. None stood out individually on the other 16 items covering civic activity, knowledge and political responses, although pooled similarity was elevated. Adjustment is within each check. These exploratory comparisons can reflect who was available to interview.
* **Repetition and missingness.** Among 13,877 comparable pairs within cells, there were no exact matches. Among 1,568 interviews with complete answers on four 0–10 items, no interviewer showed significant excess repetition of a nonconstant pattern or of identical scores across all four items. No interviewer showed significant excess missing contact responses. [Pairs](results/pairs.csv) · [Checks](results/screens.csv)

## Implications

Interviewer-specific similarities coexist with a positive estimated narrowing under every three-person omission. Polling stations can differ within a team. If an interviewer covered a distinct neighborhood, shuffling labels breaks that geographic relationship. We cannot separate that explanation from interviewing practices without finer assignment records. The diagnostics alone provide no basis for excluding respondents or inferring misconduct. See also [variation in contact rates](../f016_interviewer_variation/README.md).

## Reproduce

Restore the [original inputs](../../upstream/dataverse_v1/README.md). In a Python environment with Git and R available, run from the repository root:

```sh
python3 -m pip install numpy==2.3.5 pandas==2.3.3 scipy==1.16.3 'git+https://github.com/finite-sample/interviewer-checks.git@452cb1ca0561418caca2e7e71d8daddd8d85a359'
make interviewers
```

Tested with Python 3.14 and a local installation of that commit. The [runner](run.sh) verifies file hashes and removes the temporary coded file on exit. [Preparation](prepare.R) excludes identifiers and treats negative response codes as missing. The [checks](patterns.py) use seed zero and compare each fitted interaction with a separate calculation from group means. Only aggregate outputs are tracked.
