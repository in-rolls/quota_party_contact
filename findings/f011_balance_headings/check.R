d <- readRDS("data/deposit/analysissurveydata.RDS")
z <- na.omit(d[c(
  "d_gender", "boothname", "mcdvisit", "femalevisit", "malevisit",
  "mixvisit", "res2007", "res2012", "res2017", "educatehighschool", "evermarried",
  "d_age_val", "borndelhi", "employed", "child", "casterel2", "ownhouse", "d_hsize",
  "z2householditems", "q_yn_usebus", "enumerator_gender"
)])
stopifnot(all(table(z$res2017) == c(680, 769)))
m <- z[c(
  "educatehighschool", "evermarried", "d_age_val", "borndelhi", "employed",
  "child", "ownhouse", "d_hsize", "z2householditems", "enumerator_gender"
)]
for (k in 1:3) m[[paste0("casterel2_", k)]] <- z$casterel2 == k
out <- data.frame(
  term = names(m), open = colMeans(m[z$res2017 == 0, ]),
  reserved = colMeans(m[z$res2017 == 1, ])
)
out$diff <- out$reserved - out$open
stopifnot(round(out$open[3], 3) == 36.946, round(out$reserved[3], 3) == 36.103)
print(out, digits = 4)
write.csv(out, "findings/f011_balance_headings/results/balance.csv", row.names = FALSE)
