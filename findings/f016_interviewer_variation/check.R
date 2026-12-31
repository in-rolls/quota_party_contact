raw <- readRDS("data/deposit/rawsurveydata.RDS")
d <- readRDS("data/deposit/analysissurveydata.RDS")
stopifnot(
  identical(raw$uniqueid, d$uniqueid),
  identical(raw$ee_enumeratorname.b, d$ee_enumeratorname.b),
  all((raw$p_yn_mcd_visit.b != "None") == d$mcdvisit, na.rm = TRUE)
)
d$id <- factor(raw$ee_enumeratorname.b)
z <- subset(d, !is.na(mcdvisit))
stopifnot(nrow(z) == 1601, !anyNA(z$id), nlevels(z$id) == 16)
interaction_term <- function(data) {
  unname(coef(lm(mcdvisit ~ res2017 * d_gender, data))[4])
}
audit <- function(person) {
  a <- z[z$id == person, ]
  b <- z[z$id != person, ]
  # Each comparison excludes the focal interviewer from the peer average.
  self <- tapply(a$mcdvisit, a$wardteamid, mean)
  peers <- tapply(b$mcdvisit, b$wardteamid, mean)
  diff <- na.omit(as.vector(self - peers))
  stopifnot(length(diff) == length(unique(a$wardteamid)))
  same <- function(x) tapply(x$mcdvisit, list(x$wardteamid, x$d_gender), mean)
  within <- na.omit(as.vector(same(a) - same(b)))
  data.frame(
    sex_cells = length(within), lower = sum(within < 0), higher = sum(within > 0),
    within_sex = mean(within),
    n = nrow(a), yes = sum(a$mcdvisit), rate = mean(a$mcdvisit),
    women = sum(a$d_gender), wards = length(unique(a$boothname)),
    teams = length(diff), below = sum(diff < 0), above = sum(diff > 0),
    mean_difference = mean(diff), gap_without = unname(coef(lm(mcdvisit ~ d_gender, b))[2]),
    interaction_without = interaction_term(b)
  )
}
out <- do.call(rbind, lapply(levels(z$id), audit))
out <- out[order(out$rate), ]
print(round(out[c(1, 16), ], 4))
print(range(out$interaction_without))
print(coef(lm(mcdvisit ~ d_gender, z))[2])
print(coef(lm(mcdvisit ~ d_gender + wardteamid, z))[2])
print(coef(lm(mcdvisit ~ d_gender + wardteamid + id, z))[2])
print(interaction_term(z))
print(coef(lm(mcdvisit ~ res2017 * d_gender + id * d_gender, z))["res2017:d_gender"])
stopifnot(sum(out$n) == 1601, sum(out$yes) == 954)
write.csv(out, "findings/f016_interviewer_variation/results/interviewers.csv", row.names = FALSE)
