library(clubSandwich)
d <- readRDS("data/deposit/analysissurveydata.RDS")
w <- subset(read.csv("data/deposit/Municipal_TurnoutMappingResData.csv"), election == 2017)
# Reservation distinguishes Ram Nagar East from the out-of-frame North ward.
x <- merge(d, w, by.x = c("boothname", "res2017"), by.y = c("wardname", "reswomen"), all.x = TRUE)
stopifnot(nrow(x) == 1664, !anyNA(x$acno), length(unique(x$acno)) == 17)
wards <- unique(x[c("pcname", "acno", "boothname", "wardno", "res2017")])
print(table(wards$pcname, wards$res2017))
write.csv(wards, "findings/f007_geographic_overlap/results/ward_map.csv", row.names = FALSE)
pool <- subset(w, pcname %in% wards$pcname)
extras <- combn(setdiff(pool$acno, wards$acno), 4)
frames <- apply(extras, 2, function(ids) {
  z <- subset(pool, acno %in% c(wards$acno, ids))
  c(wards = nrow(z), reserved = sum(z$reswomen))
})
print(table(frames[1, ], frames[2, ]))
x <- subset(x, !is.na(mcdvisit))
stopifnot(nrow(x) == 1601)
audit <- function(y, spec) {
  f <- reformulate(spec, y)
  m <- lm(f, x)
  z <- coef_test(m, vcov = "CR2", cluster = x$boothname, test = "Satterthwaite")
  data.frame(y, spec, z[match("res2017:d_gender", z$Coef), c("beta", "SE", "df_Satt", "p_Satt")])
}
results <- do.call(rbind, lapply(
  c("femalevisit", "malevisit", "mixvisit", "mcdvisit"),
  function(y) {
    rbind(
      audit(y, "res2017*d_gender"),
      audit(y, "res2017*d_gender+factor(pcname)*d_gender")
    )
  }
))
print(results, digits = 3)
write.csv(results, "findings/f007_geographic_overlap/results/geography.csv", row.names = FALSE)
# Give every ward equal weight and compute its gap directly from respondents.
g <- reshape(aggregate(mcdvisit ~ pcname + boothname + res2017 + d_gender, x, mean),
  idvar = c("pcname", "boothname", "res2017"), timevar = "d_gender", direction = "wide"
)
g$gap <- g$mcdvisit.1 - g$mcdvisit.0
print(coef(lm(gap ~ res2017, g)))
print(coef(lm(gap ~ res2017 + pcname, g)))
print(aggregate(gap ~ pcname + res2017, g, mean))
write.csv(g, "findings/f007_geographic_overlap/results/geographic_gaps.csv", row.names = FALSE)
sets <- split(seq_len(nrow(g)), g$pcname)
choices <- lapply(sets, function(idx) combn(idx, sum(g$res2017[idx]), simplify = FALSE))
grid <- expand.grid(lapply(choices, seq_along))
centered <- residuals(lm(gap ~ pcname, g))
stats <- apply(grid, 1, function(row) {
  selected <- unlist(Map(function(a, i) a[[i]], choices, row))
  sum(centered[selected])
})
stopifnot(length(stats) == 360)
print(mean(abs(stats) >= abs(sum(centered * g$res2017)) - 1e-10))
