library(fwildclusterboot)
x <- readRDS("data/deposit/analysissurveydata.RDS")
test <- function(data, y) {
  data$male <- 1 - data$d_gender
  data$outcome <- data[[y]]
  base <- lm(outcome ~ res2017 * d_gender, data)
  women <- lm(outcome ~ res2017 * male, data)
  pooled <- lm(outcome ~ res2017, data)
  stopifnot(
    max(abs(fitted(base) - fitted(women))) < 1e-10,
    nobs(base) == nrow(data), length(unique(data$boothname)) == 17
  )
  # Full enumeration avoids dependence on the original random number stream.
  run <- function(model, term, label) {
    b <- boottest(model,
      clustid = "boothname", param = term, B = 2^17,
      type = "rademacher", conf_int = FALSE, nthreads = 1
    )
    data.frame(y, label, n = nrow(data), estimate = unname(coef(model)[term]), p = b$p_val)
  }
  rbind(
    run(pooled, "res2017", "pooled"), run(base, "res2017", "men"),
    run(women, "res2017", "women"), run(base, "res2017:d_gender", "interaction")
  )
}
out <- do.call(rbind, lapply(c(
  "mcdvisit", "femalevisit", "malevisit", "mixvisit",
  "knowledgeindex", "ppindex", "nonppindex"
), function(y) {
  z <- if (y %in% c("knowledgeindex", "ppindex", "nonppindex")) {
    subset(x, !is.na(ppindex))
  } else {
    subset(x, !is.na(mcdvisit))
  }
  test(z, y)
}))
print(out, digits = 4)
write.csv(out, "findings/f024_ward_bootstrap/results/bootstrap.csv", row.names = FALSE)
