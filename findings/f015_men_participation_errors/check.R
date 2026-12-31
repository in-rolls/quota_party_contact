library(clubSandwich)
d <- readRDS("data/deposit/analysissurveydata.RDS")
lines <- readLines("data/deposit/2_DataAnalysis.R", warn = FALSE)
stopifnot(grepl("list(robust_se1_m, robust_se2_m,robust_se3_m)", lines[1517], fixed = TRUE))
# Reconstruct the models left in memory before the participation regressions.
q <- subset(d, know_mcdcouncillor2.b == 0 & !is.na(mcdvisit))
adjust <- malevisit ~ res2017 + educatehighschool + evermarried + d_age_val +
  borndelhi + employed + child + factor(casterel2) + ownhouse
qa <- q[complete.cases(q[all.vars(adjust)]), ]
stopifnot(nrow(q) == 1217, nrow(qa) == 1094)
se <- function(fit, x) sqrt(diag(vcovCR(fit, cluster = x$boothname, type = "CR0")))[1:2]
old <- cbind(
  se(lm(malevisit ~ res2017, q), q), se(lm(adjust, qa), qa),
  se(lm(femalevisit ~ res2017 * d_gender, q), q)
)
outcomes <- c("knowledgeindex", "ppindex", "nonppindex")
published <- read.csv("reproduction/results/participation.csv")
audit <- function(s) {
  x <- subset(d, d_gender == s & !is.na(ppindex))
  printed <- subset(published, sex == if (s == 1) "women" else "men")
  constants <- if (s == 1) c(.012, .025, .007) else c(.024, .042, .016)
  do.call(rbind, lapply(seq_along(outcomes), function(i) {
    m <- lm(reformulate("res2017", outcomes[i]), x)
    err <- se(m, x)
    check <- sandwich::vcovCL(m, cluster = x$boothname, type = "HC0", cadjust = FALSE)
    stopifnot(
      max(abs(sqrt(diag(check)) - err)) < 1e-10,
      round(coef(m)[2], 3) == printed$b[i]
    )
    data.frame(
      sex = printed$sex[i], outcome = outcomes[i], n = nrow(x),
      term = names(err), estimate = coef(m), printed = c(constants[i], printed$se[i]),
      supplied = if (s == 1) err else old[, i], own_model = err, row.names = NULL
    )
  }))
}
out <- rbind(audit(0), audit(1))
stopifnot(
  all(round(out$supplied, 3) == out$printed),
  all(round(out$own_model[1:6], 3) != out$printed[1:6])
)
print(out, digits = 4)
write.csv(out, "findings/f015_men_participation_errors/results/a16.csv", row.names = FALSE)
