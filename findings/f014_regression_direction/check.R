x <- read.csv("data/deposit/Municipal_TurnoutMappingResData.csv")
key <- c("acname", "acno", "commonname", "pcno", "pcname", "mcdcorp")
d <- merge(subset(x, election == 2007), subset(x, election == 2012)[c(key, "reswomen")], by = key)
stopifnot(nrow(d) == 272, !anyDuplicated(d$commonname))
previous <- with(d, list(
  BJP = trimws(eci_party1) == "BJP", INC = trimws(eci_party1) == "INC",
  margin = mov, candidates = ncand, female_share = female_cand / ncand,
  voter_share = female_voter * 100 / tot_voter, turnout = femaleturnoutper, winner = winner_voteshare
))
r <- d$reswomen.y
out <- do.call(rbind, lapply(names(previous), function(name) {
  y <- as.numeric(previous[[name]])
  model <- lm(y ~ r)
  data.frame(name, n = nobs(model), as_run = coef(model)[2], as_described = coef(lm(r ~ y))[2])
}))
stopifnot(all(round(out$as_run, 3) == c(-.077, .059, .230, -.587, .014, -.054, .451, .778)))
print(out)
write.csv(out, "findings/f014_regression_direction/results/direction.csv", row.names = FALSE)
