x <- haven::read_dta("data/deposit/PoliticianSurveyData.dta")
stopifnot(identical(as.numeric(attr(x$gender1, "labels")[c("F", "M")]), c(1, 2)))
x$female <- as.numeric(x$gender1 == 1)
m <- lm(respond ~ gender1 + factor(eciparty1) + factor(winnerhighedu) + factor(resSC) +
  scale(winnervoteshare) + scale(mov) + factor(pcname), data = x)
f <- update(m, . ~ . - gender1 + female)
stopifnot(max(abs(fitted(m) - fitted(f))) < 1e-10, round(coef(m)[2], 3) == .025)
extract <- function(model, name) {
  data.frame(
    term = name, b = coef(model)[name],
    se = sqrt(sandwich::vcovHC(model, type = "HC1")[name, name])
  )
}
out <- rbind(extract(m, "gender1"), extract(f, "female"))
print(out)
write.csv(out, "findings/f013_gender_reference/results/response.csv", row.names = FALSE)
