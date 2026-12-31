d <- readRDS("data/deposit/analysissurveydata.RDS")
w <- subset(read.csv("data/deposit/Municipal_TurnoutMappingResData.csv"), election == 2017)
key <- readxl::read_excel("data/deposit/TranslatedCodebookAndSurvey_English.xlsx",
  sheet = "list of ac and wards"
)
key <- subset(key, studystatusnew == "selected")
key$wardno <- sprintf("%03d-%s", key$wardno, toupper(substr(key$mcdtype, 1, 1)))
stopifnot(
  nrow(w) == 272, !anyDuplicated(w$wardno), nrow(key) == 17,
  setequal(key$wardname, d$boothname), !anyDuplicated(key$wardname)
)
a <- w[match(key$wardno, w$wardno), ]
stopifnot(
  all(a$wardname == key$wardname),
  all(d$res2017 == a$reswomen[match(d$boothname, a$wardname)])
)
survey <- subset(d, !is.na(ppindex))
compare <- function(sex) {
  z <- subset(survey, d_gender == sex)
  group <- factor(z$boothname, levels = a$wardname)
  data.frame(
    ward = a$wardno, reserved = a$reswomen, woman = sex, n = as.vector(table(group)),
    reported = as.numeric(tapply(z$ppindex, group, sum)),
    voted = if (sex) a$female_voter else a$male_voter,
    registered = if (sex) a$female_electorate else a$male_electorate
  )
}
out <- rbind(compare(0), compare(1))
stopifnot(sum(out$n) == 1640, sum(out$reported) == 1101, all(out$n > 0))
out$rate <- out$reported / out$n
out$admin <- out$voted / out$registered
print(aggregate(cbind(n, reported, voted, registered) ~ woman, out, sum))
print(aggregate(cbind(n, reported, voted, registered) ~ woman + reserved, out, sum))
for (s in 0:1) {
  x <- subset(out, woman == s)
  print(c(
    survey = sum(x$reported) / sum(x$n), registered = sum(x$voted) / sum(x$registered),
    same_mix = weighted.mean(x$admin, x$n), above = sum(x$rate > x$admin)
  ))
}
for (x in list(a, w)) {
  print(with(x, tapply(
    female_voter / female_electorate - male_voter / male_electorate,
    reswomen, mean
  )))
}
print(c(electorate = sum(w$tot_electorate), extrapolated = mean(d$mcdvisit, na.rm = TRUE) * sum(w$tot_electorate)))
print(head(out, 2))
# Check whether disagreement in the two total-vote fields drives the contrast.
stopifnot(
  max(abs(w$male_voter / w$male_electorate * 100 - w$maleturnoutper)) < 1e-6,
  max(abs(w$female_voter / w$female_electorate * 100 - w$femaleturnoutper)) < 1e-6
)
out$total_difference <- (a$totalvotes - a$tot_voter)[match(out$ward, a$wardno)]
for (limit in c(0, 10, 100, Inf)) {
  z <- subset(out, abs(total_difference) <= limit)
  print(c(limit = limit, wards = nrow(z) / 2))
  print(aggregate(cbind(n, reported, voted, registered) ~ woman, z, sum))
}
write.csv(out, "findings/f017_turnout_gap/results/turnout.csv", row.names = FALSE)
