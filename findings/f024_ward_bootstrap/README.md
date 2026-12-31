## Published comparison

[Article p. 1424, Table 3 discussion](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/CC634E181B12B60693FD27C16B41ACB1/S0003055423000953a.pdf/representation_from_below_how_womens_grassroots_party_activism_promotes_equal_political_participation.pdf#page=10)

> women politicians halve the inequality in partisan contact

> 1,540 additional women get contacted in reserved constituencies.

## What changes

The first statement describes the sample well. The second scales the change in the gap by the number of women. For women alone, the estimate is 3.82 percentage points (about 763 per 20,000 if representative). The bootstrap gives very different evidence for these two comparisons.

| Reserved minus open, in points on a 0–100 scale | Women | Men | Women minus men |
|---|---:|---:|---:|
| Any contact | +3.82 (.437) | −3.89 (.100) | +7.71 (.065) |
| All-women groups | +9.16 (<.001) | +9.09 (.004) | +0.07 (.980) |
| All-men groups | −8.61 (.058) | −16.33 (<.001) | +7.71 (.011) |
| Knowledge | +3.48 (.180) | −3.73 (.336) | +7.21 (.047) |
| Voting | −3.29 (.440) | −4.20 (.230) | +0.91 (.816) |
| Non-electoral index | −1.35 (.206) | −2.91 (.027) | +1.56 (.393) |

Parentheses give two-sided p-values. The knowledge contrast offers some support for narrower gaps. Treat it as exploratory given multiple outcomes. The pooled non-electoral index fell 2.33 points (p = .022). The data leave considerable uncertainty about the change for women in overall contact.

## Reproduce

Run `Rscript --vanilla findings/f024_ward_bootstrap/check.R` with [fwildclusterboot](https://s3alfisc.github.io/fwildclusterboot/reference/boottest.lm.html) 0.14.3. [Script](check.R) and [all 28 results](results/bootstrap.csv).

Changing the reference sex leaves fitted values identical and directly tests the slope for women. The interaction tests whether the slopes differ. Use the 1,601 contact respondents and the 1,640 with reported votes for the participation models as in A15–16. The null-imposed wild bootstrap flips residual signs together within each of 17 wards. The package warns about full enumeration by design. All 131,072 patterns include opposite signs with identical absolute statistics. This removes simulation noise (compare Table 3's .064 with .0647 here). It cannot validate how reservations or survey wards were selected.

## Implications

For any visit, the change among women has bootstrap p = .437. The change in the gap has p = .065. The two tests answer different questions.

Run the [baseline](../../README.md) first. Commands use the repository root. [check.R](check.R) · [Earlier review](https://github.com/in-rolls/delhi_canvassing/pull/48)
