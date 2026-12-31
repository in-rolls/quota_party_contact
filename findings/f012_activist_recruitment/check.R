a <- readRDS("data/deposit/ActivistSurveyData.RDS")
e <- new.env()
load("../quota_nominations/data/deposit/1_RawData/ActivistSurveyData.RData", e)
b <- e$alldata
stopifnot(
  nrow(a) == 1215, !anyDuplicated(a$instanceID),
  identical(a$instanceID, b$KEY), identical(a$woman, b$woman),
  identical(a$interviewparty, b$interviewparty),
  all((a$creditsomeone == 1) == !is.na(a$creditgen))
)
counts <- function(z) {
  data.frame(
    party = if (length(unique(z$interviewparty)) == 1) {
      as.character(z$interviewparty[1])
    } else {
      "pooled"
    }, woman = z$woman[1], n = nrow(z),
    any = sum(z$creditsomeone), woman_recruiter = sum(z$creditgen == 2, na.rm = TRUE)
  )
}
out <- do.call(rbind, lapply(c(split(a, a$woman), split(a, a[c("woman", "interviewparty")])), counts))
out$conditional <- out$woman_recruiter / out$any
out$unconditional <- out$woman_recruiter / out$n
print(out)
write.csv(out, "findings/f012_activist_recruitment/results/recruitment.csv", row.names = FALSE)
