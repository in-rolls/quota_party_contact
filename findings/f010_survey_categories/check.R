d <- readRDS("data/deposit/analysissurveydata.RDS")
raw <- readRDS("data/deposit/rawsurveydata.RDS")
stopifnot(identical(d$uniqueid, raw$uniqueid))
print(table(raw$d_education, d$educatehighschool))
print(table(raw$d_religion, d$casterel2))
stopifnot(
  sum(d$educatehighschool == 1 & raw$d_education == 3) == 362,
  sum(d$casterel2 == 3 & raw$d_religion != 2, na.rm = TRUE) == 43
)
# Codes 3 and 4 identify grades 5–8 and 9–10. Bracket the ambiguous category.
out <- do.call(rbind, lapply(3:5, function(k) {
  z <- d
  z$educatehighschool <- as.numeric(raw$d_education >= k)
  m <- lm(mcdvisit ~ res2017 * d_gender + educatehighschool + evermarried + d_age_val +
    borndelhi + employed + child + factor(casterel2) + ownhouse, z)
  data.frame(
    min_code = k, positive = sum(z$educatehighschool), n = nobs(m),
    gap_change = coef(m)["res2017:d_gender"]
  )
}))
print(out)
write.csv(out, "findings/f010_survey_categories/results/coding.csv", row.names = FALSE)
