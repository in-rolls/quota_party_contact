d <- readRDS("data/deposit/analysissurveydata.RDS")
raw <- readRDS("data/deposit/rawsurveydata.RDS")
print(table(raw$d_education, d$educatehighschool, useNA = "ifany"))
print(table(raw$d_religion, d$casterel2, useNA = "ifany"))
code <- readxl::read_excel("data/deposit/TranslatedCodebookAndSurvey_English.xlsx",
  sheet = "baseline", col_names = FALSE, .name_repair = "minimal"
)
print(as.matrix(code[code[[3]] %in% c("d_education", "d_religion", "d_caste"), 6:10]))
a <- na.omit(d[c(
  "d_gender", "boothname", "mcdvisit", "femalevisit", "malevisit",
  "mixvisit", "res2007", "res2012", "res2017", "educatehighschool", "evermarried",
  "d_age_val", "borndelhi", "employed", "child", "casterel2", "ownhouse"
)])
a3 <- lm(malevisit ~ res2017 * d_gender + educatehighschool + evermarried + d_age_val +
  borndelhi + employed + child + factor(casterel2) + ownhouse, a)
a4 <- update(a3, mcdvisit ~ .)
a6 <- lm(
  ppindex ~ mcdvisit + educatehighschool + evermarried + d_age_val +
    borndelhi + employed + child + ownhouse + factor(casterel2),
  subset(d, d_gender == 1 & res2017 == 1)
)
compare <- function(model, column, label, term, printed) {
  b <- unname(coef(model)[term])
  stopifnot(all(round(b, 3) == printed))
  data.frame(column, label, term, printed, b)
}
out <- rbind(
  compare(
    a3, "A3.4", c("Woman", "At least 10th", "Age"),
    c("ownhouse", "d_gender", "evermarried"), c(.005, -.127, .012)
  ),
  compare(
    a4, "A4.4", c("OBC", "SC/ST"), paste0("factor(casterel2)", 1:2),
    c(.005, .047)
  ),
  compare(
    a6, "A6.2", c("OBC", "SC/ST", "Muslim", "Own House"),
    c("ownhouse", paste0("factor(casterel2)", 1:3)),
    c(.118, .017, .018, -.042)
  )
)
print(out)
write.csv(out, "findings/f008_coefficient_labels/results/controls.csv", row.names = FALSE)
