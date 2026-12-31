d <- haven::read_dta("data/deposit/PoliticianSurveyData.dta")
b <- readRDS("data/deposit/BiharPoliticianSurvey.RDS")
stopifnot(
  nrow(b) == 1887, !anyDuplicated(b$rec_responseid),
  all(table(b$politician) == c(734, 1153))
)
x <- subset(d, respond == 1)
stopifnot(nrow(x) == 92, all(x$camporg %in% c("", "0", "1")))
tab <- function(site, group, y) {
  do.call(rbind, lapply(c("Female", "Proxy (Male)", "Male"), function(g) {
    v <- y[group == g]
    yes <- sum(v, na.rm = TRUE)
    n <- sum(!is.na(v))
    data.frame(site, g, yes, n,
      missing = length(v) - n, rate = yes / n,
      lower = yes / length(v), upper = (yes + length(v) - n) / length(v)
    )
  }))
}
delhi <- tab(
  "Delhi", c("Female", "Proxy (Male)", "Male")[as.numeric(x$who)],
  ifelse(x$camporg == "", NA, x$camporg == "1")
)
bihar <- function(z, site) tab(site, z$whoresp, z$camptype == "Balanced or mostly women")
out <- rbind(
  delhi, bihar(b, "Bihar"), bihar(subset(b, politician == "Mukhiya incumbent"), "Mukhiya"),
  bihar(subset(b, politician == "Sarpanch candidate"), "Sarpanch")
)
stopifnot(sum(out$n[1:3]) == 82, sum(out$n[4:6]) == 1562)
print(out, digits = 4)
write.csv(out, "findings/f020_bihar_campaigns/results/campaign.csv", row.names = FALSE)
compare <- function(z) {
  print(c(
    observed = z$rate[1] - z$rate[2], lower = z$lower[1] - z$upper[2],
    upper = z$upper[1] - z$lower[2]
  ))
  print(fisher.test(cbind(z$yes, z$n - z$yes)[1:2, ])$p.value)
}
compare(delhi)
compare(out[4:6, ])
