d <- readRDS("data/deposit/analysissurveydata.RDS")
ys <- c("femalevisit", "malevisit", "mixvisit", "mcdvisit")
vars <- c("res2017", "d_gender", "boothname", "res2007", "res2012")
controls <- c(
  "educatehighschool", "evermarried", "d_age_val", "borndelhi",
  "employed", "child", "ownhouse"
)
z <- na.omit(d[c(ys, vars, controls, "casterel2")])
W <- model.matrix(~ boothname - 1, z)
A <- combn(17, 9, function(i) as.numeric(seq_len(17) %in% i))
stopifnot(ncol(A) == 24310, ncol(W) == 17)
obs <- which(colSums(A * as.vector(crossprod(W, z$res2017))) == sum(z$res2017))
stopifnot(length(obs) == 1)
test <- function(include) {
  rhs <- c("d_gender", controls, if (include) "factor(casterel2)")
  Q <- qr(model.matrix(reformulate(rhs), z))
  # Residualize once. For each assignment regress the outcome on two
  # residualized columns, reservation and reservation times gender.
  U <- qr.resid(Q, W)
  V <- qr.resid(Q, W * z$d_gender)
  product <- function(u, v) colSums(A * (crossprod(u, v) %*% A))
  uu <- product(U, U)
  uv <- product(U, V)
  vv <- product(V, V) - uv^2 / uu
  do.call(rbind, lapply(ys, function(y) {
    tau <- diff(tapply(z[[y]], z$res2017, mean))
    Y <- qr.resid(Q, z[[y]] - tau * z$res2017)
    uy <- drop(crossprod(A, crossprod(U, Y)))
    vy <- drop(crossprod(A, crossprod(V, Y)))
    b <- (vy - uv * uy / uu) / vv
    df <- nrow(z) - Q$rank - 2
    Fstat <- b^2 * vv * df / (sum(Y^2) - uy^2 / uu - b^2 * vv)
    m <- lm(reformulate(c(rhs, "res2017", "res2017:d_gender"), y), z)
    stopifnot(
      abs(tail(coef(m), 1) - b[obs]) < 1e-9,
      abs(tail(summary(m)$coefficients[, 3], 1)^2 - Fstat[obs]) < 1e-8
    )
    data.frame(y, include,
      n = nrow(z), interaction = b[obs], F_obs = Fstat[obs],
      upper_tail = mean(Fstat >= Fstat[obs] - 1e-10)
    )
  }))
}
out <- rbind(test(FALSE), test(TRUE))
print(out)
write.csv(out, "findings/f009_randomization_controls/results/ri.csv", row.names = FALSE)
