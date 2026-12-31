library(clubSandwich)
form <- readxl::read_excel("data/deposit/TranslatedCodebookAndSurvey_English.xlsx",
  sheet = "baseline", col_names = FALSE, .name_repair = "minimal"
)
ids <- c("p_yn_mcdmet", "p_yn_votemcd", "p_yn_mcd_visit")
stopifnot(identical(match(ids, form[[3]]), 126:128))
h <- paste(readLines("data/deposit/OriginalHindiSurvey.html", warn = FALSE), collapse = " ")
text <- gsub("[[:space:]]+", " ", gsub("<[^>]+>", " ", h))
pos <- vapply(ids, function(item) regexpr(item, text, fixed = TRUE)[1], integer(1))
stopifnot(
  all(pos > 0), all(diff(pos) > 0),
  grepl("आपके पास या आपके घर", text, fixed = TRUE)
)
print(substr(text, pos[2], pos[3] + 120))
d <- readRDS("data/deposit/analysissurveydata.RDS")
early <- c(
  "q_yn_regcomplaint", "p_partici_polisoccause", "p_partici_actionpolisoc",
  "p_partici_womencause", "p_partici_actionenvi"
)
print(match(early, form[[3]]))
d$earlier <- rowSums(d[early], na.rm = TRUE) / 5
d$meeting <- ifelse(is.na(d$p_yn_mcdmet), 0, d$p_yn_mcdmet)
stopifnot(max(abs((5 * d$earlier + d$meeting) / 6 - d$nonppindex)) < 1e-12)
estimate <- function(z) {
  fit <- function(y) {
    m <- lm(reformulate(c(
      "mcdvisit", "factor(wardteamid)", "educatehighschool",
      "evermarried", "d_age_val", "borndelhi", "employed", "child",
      "ownhouse", "factor(casterel2)"
    ), y), z, na.action = na.omit)
    ward <- z$boothname[match(rownames(model.frame(m)), rownames(z))]
    test <- coef_test(m, vcov = "CR2", cluster = ward, test = "Satterthwaite")
    data.frame(
      woman = z$d_gender[1], reserved = z$res2017[1], y, n = nobs(m),
      b = test$beta[2], se = test$SE[2], p = test$p_Satt[2]
    )
  }
  out <- do.call(rbind, lapply(c("nonppindex", "earlier", "meeting"), fit))
  stopifnot(abs(out$b[1] - (5 * out$b[2] + out$b[3]) / 6) < 1e-10)
  out
}
out <- do.call(rbind, lapply(split(d, d[c("d_gender", "res2017")]), estimate))
print(out, digits = 4)
write.csv(out, "findings/f021_question_order/results/order.csv", row.names = FALSE)
