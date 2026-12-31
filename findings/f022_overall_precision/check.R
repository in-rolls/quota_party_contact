library(clubSandwich)
x <- readRDS("data/deposit/analysissurveydata.RDS")
z <- subset(x, !is.na(mcdvisit))
stopifnot(nrow(z) == 1601, sum(z$res2017) == 846)
m <- lm(mcdvisit ~ res2017, z)
ci <- conf_int(m, vcov = "CR2", cluster = z$boothname, level = .90)
print(ci)
print(conf_int(m, vcov = "CR2", cluster = z$boothname))
# Under common within-ward correlation rho, an individual-weighted contrast
# has variance p(1-p) times (1-rho) sum(w^2) + rho sum(ward weight sums^2).
w <- function(flag) as.numeric(flag) / sum(flag)
overall <- w(z$res2017 == 1) - w(z$res2017 == 0)
gap <- w(z$res2017 == 1 & z$d_gender == 1) - w(z$res2017 == 0 & z$d_gender == 1) -
  w(z$res2017 == 1 & z$d_gender == 0) + w(z$res2017 == 0 & z$d_gender == 0)
stopifnot(
  abs(sum(overall * z$mcdvisit) - coef(m)[2]) < 1e-10,
  abs(sum(gap * z$mcdvisit) - coef(lm(mcdvisit ~ res2017 * d_gender, z))[4]) < 1e-10
)
evaluate <- function(label, a, rho) {
  p <- mean(z$mcdvisit)
  v <- (1 - rho) * sum(a^2) + rho * sum(tapply(a, z$boothname, sum)^2)
  se <- sqrt(p * (1 - p) * v)
  power <- function(delta) {
    k <- qnorm(.975)
    pnorm(-k - delta / se) + pnorm(delta / se - k)
  }
  data.frame(label, rho, se,
    power_6 = power(.06), power_10_3 = power(.103),
    mde80 = uniroot(function(delta) power(delta) - .8, c(0, 1), tol = 1e-10)$root
  )
}
out <- do.call(rbind, lapply(c(0, .001, .01, .03), function(rho) {
  rbind(evaluate("overall", overall, rho), evaluate("interaction", gap, rho))
}))
print(out, digits = 4)
write.csv(out, "findings/f022_overall_precision/results/precision.csv", row.names = FALSE)
