# Representation from Below

[Article](https://doi.org/10.1017/S0003055423000953) · [Dataverse V1](https://doi.org/10.7910/DVN/CLYDWU) · [Exhibit ledger](reproduction/exhibits.csv)

## Reproduction

The patched preparation script reproduced all 78 columns for 1,664 respondents. The analysis generated 25 files. Table 3 column 2 reproduces the reservation-by-gender interaction of .077 (SE .037) on 1,601 respondents. The [independent contrasts](reproduction/results/contrasts.csv) measure a different quantity for women alone, +.0382 (SE .0439). The corresponding men's change is −.0389. The narrower gap has contributions from both groups.

**As supplied.** The [first commit](upstream/dataverse_v1/README.md) identifies the 28 files supplied locally, including all seven script inputs. All hashes matched. Both unmodified R scripts stopped at the RStudio document lookup in a noninteractive session. This does not establish failure in RStudio. We did not run the global installer, which removes the installed copy of stargazer. Stata was unavailable locally.

**Execution changes.** Preparation skips only the RStudio setup and logging calls. Analysis replaces working-directory discovery with isolated execution, uses the authors’ stargazer fix in a private library, adds fastDummies for line 1805 and skips the Table 1 and A2 PDF exports because Chrome could not launch here. The installer omitted fastDummies. We saw package build warnings, table-formatting warnings and a bootstrap confidence-inversion warning. A generated file alone is not evidence of a match.

The printed Table 3 bootstrap p-value is .064. One run gave .064 and the completed run gave .061. The randomization p-value was .061. The deposited Table A14 text and the completed run differed only in the bootstrap row, with no change at 5%. [Run comparison](reproduction/simulation.csv). Software versions and random draws can matter.

## Run from the repository root

1. [Restore the deposit](upstream/dataverse_v1/README.md). Use R, Python 3, Poppler, curl and shasum. The [R library inventory](reproduction/packages.csv) records tested versions. Run `Rscript --vanilla reproduction/setup.R` for missing packages and the isolated patch. The setup uses CRAN and may require a compiler. The exact historical environment is not pinned.
2. Run `./reproduction/run.sh` to verify hashes, rebuild the survey, extract published statistics and independently fit contact models. If publisher downloads are unavailable, place the article and supplement at `data/article.pdf` and `data/supplement.pdf`. The script checks their hashes.
3. Run `Rscript --vanilla reproduction/analysis.R --skip-pdf`. Run `Rscript --vanilla reproduction/compare.R RUN_DIRECTORY/2_Output` with the local directory printed by the first command. Omit the flag to try both exports with webshot2 and Chrome. Output stays in ignored storage.
4. For cross-study checks, restore the [AJPS inputs](https://doi.org/10.7910/DVN/9XPV4I) under the sibling quota_nominations checkout and use the pinned Delhi election release in the ballot check. [External hashes](reproduction/external.sha256) identify those inputs. The ballot check also uses pandas and pyarrow.

The [earlier review](https://github.com/in-rolls/delhi_canvassing) preserves the original discussions. The source files, respondent records and private logs remain local.
