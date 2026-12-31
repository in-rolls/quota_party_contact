d <- haven::read_dta("data/deposit/PoliticianSurveyData.dta")
w <- read.csv("data/deposit/Municipal_TurnoutMappingResData.csv")
wrong <- subset(w, votes3 > votes2)
stopifnot(
  nrow(w) == 816, nrow(wrong) == 1, wrong$wardno == "018-E",
  wrong$votes1 == 12963, wrong$votes3 == 6401, wrong$votes2 == 2809
)
old <- (12963 - 2809) * 100 / wrong$totalvotes
new <- (12963 - 6401) * 100 / wrong$totalvotes
stopifnot(abs(wrong$mov - old) < 1e-5)
print(c(old = old, new = new))
k <- abs(d$mov - old) < 1e-4
stopifnot(
  sum(k) == 1, abs(d$winnervoteshare[k] - wrong$winner_voteshare) < 1e-4,
  d$pcname[k] == "EAST"
)
e <- new.env()
load("../quota_nominations/data/deposit/2_ProcessedData/mcdallselect.RData", e)
a <- subset(na.omit(e$mcdallselect), women == 1 & is.finite(lntotalassets) & is.finite(lnage))
j <- a$commonname == "18-E" & a$election == 2017
stopifnot(nrow(a) == 972, sum(j) > 0, all(abs(a$mov[j] - old) < 1e-4))
fit <- function(repair) {
  if (repair) {
    d$mov[k] <- new
    a$mov[j] <- new
  }
  m <- lm(respond ~ gender1 + factor(eciparty1) + factor(winnerhighedu) + factor(resSC) +
    scale(winnervoteshare) + scale(mov) + factor(pcname), d)
  res <- data.frame(repair,
    model = "APSR A17", term = c("gender1", "scale(mov)"),
    rows = sum(k), b = coef(m)[c("gender1", "scale(mov)")]
  )
  for (y in c("contestmla", "majormla2")) {
    f <- reformulate(c(
      "election", "acno", "major", "wardvotesper", "mov", "criminal",
      "highedu", "age", "lntotalassets", "muslim", "sccand", "obc"
    ), y)
    res <- rbind(res, data.frame(repair,
      model = paste("AJPS A6", y), term = c("major", "mov"),
      rows = sum(j), b = coef(lm(f, a))[c("major", "mov")]
    ))
  }
  res
}
out <- rbind(fit(FALSE), fit(TRUE))
print(out)
write.csv(out, "findings/f018_runner_up/results/margin.csv", row.names = FALSE)
