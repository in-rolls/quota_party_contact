x <- readRDS("data/deposit/analysissurveydata.RDS")
w <- read.csv("data/deposit/Municipal_TurnoutMappingResData.csv")
ballot <- read.csv("findings/f003_candidates_and_winners/results/ward_candidates.csv")
# Two wards are called Ram Nagar. Only the eastern one has no women's quota.
keys <- unique(data.frame(wardname = as.character(x$boothname), reswomen = x$res2017))
m <- merge(keys, subset(w, election == 2017), by = c("wardname", "reswomen"), all.x = TRUE)
stopifnot(nrow(m) == 17, !anyNA(m$wardno), !anyDuplicated(m$wardname))
m$ward <- sub("^0+", "", m$wardno)
m$women_open_major <- ifelse(m$reswomen == 1, NA, m$ward %in% ballot$ward)
d <- na.omit(x[c(
  "boothname", "res2017", "res2007", "res2012", "d_gender",
  "mcdvisit", "malevisit", "femalevisit", "mixvisit"
)])
stopifnot(nrow(d) == 1601)
fit <- function(drop) {
  keep <- subset(d, boothname != drop)
  b <- coef(lm(mcdvisit ~ res2017 * d_gender, keep))
  c(n = nrow(keep), women = unname(b[2] + b[4]), gap_change = unname(b[4]))
}
out <- cbind(
  m[c("wardname", "ward", "resstatus", "women_open_major")],
  t(vapply(m$wardname, fit, numeric(3)))
)
print(fit(""))
print(out)
print(subset(w, election == 2017 & wardno == "032-E", select = c(wardname, resstatus)))
write.csv(out, "findings/f003_candidates_and_winners/results/omit_ward.csv", row.names = FALSE)
city <- subset(w, election == 2017 & reswomen == 0)
index <- match(ballot$ward, sub("^0+", "", city$wardno))
stopifnot(!anyNA(index), nrow(city) == 134, !anyDuplicated(city$wardno))
counts <- tabulate(index, nrow(city))
print(table(city$female_mrpartycand, counts))
stopifnot(all(counts == city$female_mrpartycand), sum(counts) == 19)
