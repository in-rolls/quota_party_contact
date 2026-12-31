library(clubSandwich)
d <- readRDS("data/deposit/analysissurveydata.RDS")
d$group <- factor(d$mcdvisitredcode,
  levels = c(2, 1, 3, 0),
  labels = c("men", "women", "mixed", "none")
)
fit <- function(data, y, by_type) {
  exposure <- if (by_type) "group" else "mcdvisit"
  f <- reformulate(c(
    exposure, "factor(wardteamid)", "educatehighschool",
    "evermarried", "d_age_val", "borndelhi", "employed",
    "child", "ownhouse", "factor(casterel2)"
  ), y)
  z <- data[complete.cases(data[all.vars(f)]), ]
  m <- lm(f, z)
  test <- coef_test(m, vcov = "CR2", cluster = z$boothname, test = "Satterthwaite")
  i <- grep(paste0("^", exposure), names(coef(m)))
  data.frame(
    woman = z$d_gender[1], reserved = z$res2017[1], y, n = nrow(z),
    wards = length(unique(z$boothname)), term = names(coef(m))[i],
    b = coef(m)[i], ordinary = summary(m)$coefficients[i, 2],
    cr0 = sqrt(diag(vcovCR(m, cluster = z$boothname, type = "CR0")))[i],
    cr2 = test$SE[i], df = test$df_Satt[i], p = test$p_Satt[i], row.names = NULL
  )
}
out <- list()
for (s in 1:0) {
  for (r in 1:0) {
    for (y in c("knowledgeindex", "ppindex", "nonppindex")) {
      z <- subset(d, d_gender == s & res2017 == r)
      out[[length(out) + 1]] <- rbind(fit(z, y, FALSE), fit(z, y, TRUE))
    }
  }
}
out <- do.call(rbind, out)
# A5–10 columns 3 and 8, then all six columns of A11 and A12 per row.
printed <- rbind(
  c(26, 46, 18, 26, 51, 18, 31, 43, 25, 34, 47, 29),
  c(57, 103, 39, 59, 118, 42, 53, 74, 43, 76, 102, 64),
  c(52, 94, 35, 42, 84, 29, 47, 65, 38, 41, 56, 35),
  c(52, 94, 35, 38, 77, 27, 47, 66, 38, 41, 56, 35)
)
out$printed <- as.vector(printed) / 1000
print(subset(out, term == "mcdvisit" | round(ordinary, 3) != printed), digits = 3)
print(colSums(round(out[c("ordinary", "cr0", "cr2")], 3) == out$printed))
stopifnot(all(round(out$ordinary, 3) == out$printed))
write.csv(out, "findings/f006_ward_clustering/results/cluster.csv", row.names = FALSE)
