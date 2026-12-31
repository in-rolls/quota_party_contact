d <- readRDS("data/deposit/analysissurveydata.RDS")
items <- list(
  knowledgeindex = c("know_mcdcouncillor2.b", "know_mcdparty2.b", "know_mcdreswomen.b"),
  nonppindex = c(
    "q_yn_regcomplaint", "p_yn_mcdmet", "p_partici_polisoccause",
    "p_partici_actionpolisoc", "p_partici_womencause", "p_partici_actionenvi"
  )
)
check <- function(index) {
  z <- d[items[[index]]]
  missing <- rowMeans(is.na(z))
  stopifnot(
    all(na.omit(unlist(z)) %in% 0:1), all(missing < 1),
    all(d[[index]] == rowSums(z, na.rm = TRUE) / ncol(z))
  )
  print(colSums(is.na(z)))
  # A missing yes raises the interaction only for reserved women or open men.
  positive <- d$res2017 == d$d_gender
  score <- function(rule, x) {
    keep <- !is.na(d$ppindex) & !is.na(x)
    cell <- with(d[keep, ], tapply(x[keep], list(res2017, d_gender), mean))
    change <- cell[2, ] - cell[1, ]
    stopifnot(identical(rownames(cell), c("0", "1")), identical(colnames(cell), c("0", "1")))
    data.frame(index, rule,
      missing_items = sum(is.na(z)), incomplete = sum(missing > 0),
      table1_n = sum(!is.na(x)), table1_men = mean(x[d$d_gender == 0], na.rm = TRUE),
      table1_women = mean(x[d$d_gender == 1], na.rm = TRUE), n = sum(keep),
      men = change[[1]], women = change[[2]], interaction = unname(diff(change))
    )
  }
  rbind(
    score("published", d[[index]]), score("available", rowMeans(z, na.rm = TRUE)),
    score("complete", rowMeans(z)), score("lower_gap", d[[index]] + missing * !positive),
    score("upper_gap", d[[index]] + missing * positive)
  )
}
out <- do.call(rbind, lapply(names(items), check))
print(out, digits = 4)
write.csv(out, "findings/f025_index_scoring/results/scoring.csv", row.names = FALSE)
