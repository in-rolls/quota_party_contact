library(clubSandwich)
x <- readRDS("data/deposit/analysissurveydata.RDS")
d <- na.omit(x[c(
  "boothname", "d_gender", "res2017", "res2012", "res2007",
  "mcdvisit", "femalevisit", "malevisit", "mixvisit"
)])
a <- subset(x, know_mcdcouncillor2.b == 0 & uniqueid %in% x$uniqueid[complete.cases(x[names(d)])])
stopifnot(nrow(d) == 1601, nrow(a) == 1217)

audit <- function(data, tab, printed) {
  rows <- lapply(c("femalevisit", "malevisit", "mixvisit"), function(y) {
    m <- lm(reformulate("res2017*d_gender", y), data)
    b <- coef(m)
    se <- sqrt(diag(vcovCR(m, cluster = data$boothname, type = "CR0")))
    cross <- sandwich::vcovCL(m, cluster = data$boothname, type = "HC0", cadjust = FALSE)
    stopifnot(max(abs(se - sqrt(diag(cross)))) < 1e-9)
    data.frame(tab, y,
      term = names(b), b, printed, se, p = 2 * pnorm(-abs(b / se)),
      row.names = NULL
    )
  })
  stopifnot(all(round(rows[[1]]$se, 3) == printed))
  result <- do.call(rbind, rows)
  result$copied_p <- 2 * pnorm(-abs(result$b / rows[[1]]$se))
  result
}
out <- rbind(
  audit(d, "2", c(.018, .026, .011, .028)),
  audit(a, "A13", c(.016, .021, .014, .030))
)
print(subset(out, y != "femalevisit" & term != "(Intercept)"))
write.csv(out, "findings/f004_copied_standard_errors/results/outcome_se.csv", row.names = FALSE)
