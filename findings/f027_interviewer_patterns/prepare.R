raw <- readRDS("data/deposit/rawsurveydata.RDS")
d <- readRDS("data/deposit/analysissurveydata.RDS")
stopifnot(nrow(d) == 1664, identical(raw$uniqueid, d$uniqueid), !anyDuplicated(d$uniqueid))
# Keep only coded answers and anonymous grouping keys in the temporary file.
items <- raw[c(8:23, 25:41)]
stopifnot(all(vapply(items, is.numeric, logical(1))))
items[items < 0] <- NA
id <- match(raw$ee_enumeratorname.b, unique(raw$ee_enumeratorname.b))
g <- data.frame(id, ward = as.integer(factor(d$boothname)), team = as.integer(factor(d$wardteamid)), sex = d$d_gender, quota = d$res2017, contact = d$mcdvisit)
stopifnot(!anyNA(g[1:4]), length(unique(id)) == 16, sum(!is.na(g$contact)) == 1601)
write.csv(cbind(g, items), commandArgs(TRUE)[1], row.names = FALSE)
