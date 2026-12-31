d <- readRDS("data/deposit/rawsurveydata.RDS")
h <- paste(readLines("data/deposit/OriginalHindiSurvey.html", warn = FALSE), collapse = " ")
text <- gsub("[[:space:]]+", " ", gsub("<[^>]+>", " ", h))
pos <- regexpr("p_yn_mcd_visit", text, fixed = TRUE)[1]
item <- substr(text, pos, pos + 420)
stopifnot(grepl("आपके पास या आपके घर", item, fixed = TRUE))
print(item)
d$reserved <- d$w_res2017 %in% c("Women", "SC Women")
summarize <- function(x) {
  y <- x$p_yn_mcd_visit.b != "None"
  data.frame(
    woman = x$d_gender[1], reserved = x$reserved[1],
    n = length(y), known = sum(!is.na(y)), yes = sum(y, na.rm = TRUE)
  )
}
cells <- do.call(rbind, lapply(split(d, d[c("d_gender", "reserved")]), summarize))
cells <- cells[order(cells$reserved, cells$woman), ]
stopifnot(all(cells$yes == c(265, 186, 275, 228)), sum(cells$known) == 1601)
cells$rate <- cells$yes / cells$known
cells$low <- cells$yes / cells$n
cells$high <- (cells$yes + cells$n - cells$known) / cells$n
print(cells)
for (w in list(c(0, -1, 0, 1), c(1, -1, -1, 1))) {
  b <- sum(w * cells$rate)
  print(c(
    estimate = b, lower = sum(w * ifelse(w > 0, cells$low, cells$high)),
    upper = sum(w * ifelse(w > 0, cells$high, cells$low))
  ))
  k <- ceiling(b * cells$known[4])
  stopifnot(b - k / cells$known[4] <= 0, b - (k - 1) / cells$known[4] > 0)
  print(c(hypothetical_reclassifications = k, share_of_yes = k / cells$yes[4]))
}
write.csv(cells, "findings/f023_home_visits/results/personal.csv", row.names = FALSE)
