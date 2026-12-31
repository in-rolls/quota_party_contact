library(clubSandwich)
raw <- readRDS("data/deposit/rawsurveydata.RDS")
d <- readRDS("data/deposit/analysissurveydata.RDS")
stopifnot(
  nrow(raw) == 1664, !anyDuplicated(raw$uniqueid), !anyNA(raw$uniqueid),
  identical(raw$uniqueid, d$uniqueid), identical(raw$d_gender, d$d_gender),
  identical(raw$boothname, d$boothname)
)
# Use response labels independently of the preparation script's factor codes.
v <- raw$p_yn_mcd_visit.b
same <- function(a, b) identical(as.numeric(a), as.numeric(b))
stopifnot(
  same(v != "None", d$mcdvisit), same(v == "Male", d$malevisit),
  same(v == "Female", d$femalevisit), same(v == "Mixed", d$mixvisit),
  same(raw$w_res2017 %in% c("Women", "SC Women"), d$res2017)
)
vars <- c(
  "d_gender", "boothname", "mcdvisit", "femalevisit", "malevisit",
  "mixvisit", "res2007", "res2012", "res2017"
)
d <- na.omit(d[vars])
stopifnot(nrow(d) == 1601, length(unique(d$boothname)) == 17)
cells <- aggregate(
  cbind(n = rep(1, nrow(d)), any = d$mcdvisit, men_only = d$malevisit),
  d[c("res2017", "d_gender")], sum
)
print(cells)
write.csv(cells, "reproduction/results/respondents.csv", row.names = FALSE)

estimate <- function(y, data) {
  model <- lm(y ~ res2017 * d_gender, data = data)
  V <- vcovCR(model, cluster = data$boothname, type = "CR0")
  L <- rbind(
    men = c(0, 1, 0, 0), women = c(0, 1, 0, 1), gap_change = c(0, 0, 0, 1),
    reserved_women_vs_open_men = c(0, 1, 1, 1)
  )
  data.frame(
    contrast = rownames(L), estimate = drop(L %*% coef(model)),
    se = sqrt(diag(L %*% V %*% t(L))), row.names = NULL
  )
}
out <- rbind(
  data.frame(outcome = "any", estimate(d$mcdvisit, d)),
  data.frame(outcome = "men_only", estimate(d$malevisit, d))
)
print(out)
stopifnot(all(round(out$estimate[c(3, 7)], 3) == .077))
write.csv(out, "reproduction/results/contrasts.csv", row.names = FALSE)

# A separate regression on women gives the same slope and CR0 uncertainty.
w <- subset(d, d_gender == 1)
fit <- lm(mcdvisit ~ res2017, w)
check <- coef_test(fit, vcov = "CR2", cluster = w$boothname, test = "Satterthwaite")
print(check)
stopifnot(
  abs(coef(fit)[2] - out$estimate[2]) < 1e-10,
  abs(sqrt(vcovCR(fit, cluster = w$boothname, type = "CR0")[2, 2]) - out$se[2]) < 1e-10
)
write.csv(as.data.frame(check), "reproduction/results/women.csv", row.names = FALSE)
interaction <- lm(mcdvisit ~ res2017 * d_gender, d)
small <- coef_test(interaction, vcov = "CR2", cluster = d$boothname, test = "Satterthwaite")
print(small)
write.csv(as.data.frame(small), "reproduction/results/interaction.csv", row.names = FALSE)
print(conf_int(fit, vcov = "CR2", cluster = w$boothname))
