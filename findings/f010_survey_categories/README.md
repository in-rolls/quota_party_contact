### Published evidence

[Supplement · p. 6 · §A.5.1](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=6)

> at least matric/10th class education level

# What does the education indicator measure?

In the English workbook baseline sheet, d_education code 3 means grades 5–8 and code 4 combines 9th and 10th. 1_DataPrep.R line 50 uses code 3 or higher. Of 1,329 people classified as having at least tenth grade, **362 report grades 5–8**. Another 348 are in the ambiguous category. A precise tenth-grade cutoff cannot be recovered from these bins.

The same script at lines 62–72 groups 241 people under religion codes at least 2. Only 198 are coded Muslim. The remaining 43 include other religions and code 9. Present this as the actual code grouping.

Run `Rscript --vanilla findings/f010_survey_categories/check.R` for [Table A4 sensitivity](results/coding.csv). The three rows retain the original threshold, include the entire 9–10 bin, or exclude that bin. These are coding alternatives. The unadjusted headline model uses neither control.

## Implications

The education indicator includes 362 respondents in grades 5–8. The unadjusted headline estimate uses neither disputed control.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/20)
