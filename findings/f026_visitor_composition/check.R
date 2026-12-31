library(clubSandwich)
d <- subset(readRDS("data/deposit/analysissurveydata.RDS"), !is.na(mcdvisit))
raw <- readRDS("data/deposit/rawsurveydata.RDS")
stopifnot(!anyDuplicated(raw$uniqueid), all(d$uniqueid %in% raw$uniqueid))
d$unknown <- as.integer(raw$p_yn_mcd_visit.b[match(d$uniqueid, raw$uniqueid)] == "Yes- do not remember")
stopifnot(
  nrow(d) == 1601, length(unique(d$boothname)) == 17,
  all(d$mcdvisit == d$femalevisit + d$malevisit + d$mixvisit + d$unknown)
)
w <- subset(d, d_gender == 1)
compare <- function(y) {
  model <- lm(reformulate("res2017*d_gender", y), d)
  v <- vcovCR(model, cluster = d$boothname, type = "CR0")
  # Both coefficients enter the change for women, including their covariance.
  L <- c(0, 1, 0, 1)
  b <- sum(L * coef(model))
  se <- sqrt(drop(L %*% v %*% L))
  cells <- tapply(w[[y]], w$res2017, mean)
  stopifnot(abs(diff(cells) - b) < 1e-10)
  data.frame(y,
    open = cells[[1]], reserved = cells[[2]], change = b, se, z = b / se,
    per20000 = b * 20000, lower = (b - 1.96 * se) * 20000, upper = (b + 1.96 * se) * 20000
  )
}
out <- do.call(rbind, lapply(c("mcdvisit", "femalevisit", "malevisit", "mixvisit", "unknown"), compare))
stopifnot(abs(out$change[1] - sum(out$change[-1])) < 1e-10)
print(out, digits = 4)
write.csv(out, "findings/f026_visitor_composition/results/reach.csv", row.names = FALSE)
