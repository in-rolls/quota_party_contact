### Published evidence

[Supplement · p. 3 · sampling design](https://static.cambridge.org/content/id/urn:cambridge.org:id:article:S0003055423000953/resource/name/S0003055423000953sup001.pdf#page=3)

> three national level constituencies of North West, North East and South Delhi were purposively selected to maximize geographic variation.

# The estimated narrowing is smaller within parliamentary constituencies

The survey deliberately covers three parliamentary constituencies (supplement pp. 2–3). They differ in both the fraction of sampled wards reserved for women and the size of the contact gap. The [ward crosswalk](results/ward_map.csv) joins names and quota status. The status resolves the two Ram Nagars. This does not independently validate quota coding.

| Parliamentary constituency | Open wards | Reserved wards | Open gap | Reserved gap |
|---|---:|---:|---:|---:|
| North East | 5 | 1 | −19.88 | −10.87 |
| North West | 1 | 5 | −0.96 | −2.33 |
| South Delhi | 2 | 3 | −16.99 | −15.53 |

These are equal-weight averages of [women minus men in each ward](results/geographic_gaps.csv), in percentage points. North West contributes mostly reserved wards and shows small gaps in both groups.

[Respondent regressions](results/geography.csv) on the same 1,601 people give a 7.71-point narrowing (ward CR2 SE 3.97). Allowing each region its own baseline for each sex gives **1.87 points** (SE 3.61, effective degrees of freedom 4.69). Region indicators alone would impose a common baseline gender gap. The men-activist interaction remains similar, 7.71 versus 7.50 points.

Run `Rscript --vanilla findings/f007_geographic_overlap/check.R` with clubSandwich. A second calculation, regressing 17 ward gaps directly, gives 9.11 points pooled and 2.83 within region. Of 360 possible labelings preserving each region's counts, 161 have at least as large an absolute within-region association (p = .447). This descriptive permutation assumes interchangeable labels within region and fixed ward gaps under the null. The actual reservation rule follows ordered lists. This is not a design-exact p-value.

This post hoc sensitivity changes the comparison and its weights. Two regions have a single ward on one side. It does not establish geographic confounding or a zero effect. The script also counts nine possible 21-constituency frames containing these 17 assembly constituencies and satisfying the stated 95 wards and 50 reservations. The actual frame and sampling draw would help distinguish them.

## Implications

The estimated narrowing drops from 7.71 to 1.87 points within the three regions. Sparse overlap limits interpretation of this alternative comparison.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/14)
