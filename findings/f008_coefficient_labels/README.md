### Published evidence

[Supplement · p. 7 · Table A3, column 4](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=7)

> At least 10th class edu.

# Read coefficient names before attaching display labels

Run `Rscript --vanilla findings/f008_coefficient_labels/check.R` with readxl. [Nine cells](results/controls.csv) link PDF rows to named coefficients. The script stops if a cell fails to reproduce. In 2_DataAnalysis.R, compare the model formulas at lines 239, 415 and 818 with positional labels around 383, 512 and 898.

* A3 column 4 prints −.127 beneath education. That is the woman respondent coefficient. The .005 printed for women is homeownership. Age .012 is marriage.
* A4 column 4 prints .005 for OBC and .047 for SC/ST. The preparation code at lines 68–72 assigns category 1 to Hindu SC/ST and category 2 to Hindu OBC. The two rows are reversed.
* A6 column 2 prints .118 for OBC. This positive voting association belongs to homeownership. The .018 under Muslim belongs to OBC. The SC/ST row still matches.

The table layouts differ. A single global relabeling would introduce more errors. Generate labels from term names in each model. The checked reservation, contact and interaction terms are not affected by moving printed control labels.

## Implications

Several control coefficients describe different respondent characteristics than their labels suggest. Relabeling leaves fitted values unchanged.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/16)
