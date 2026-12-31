# Keep simulation draws separate from deterministic coefficient checks.
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) == 1)
read <- function(file) readLines(file.path(args[1], file), warn = FALSE)
a <- read("Table2.txt")
b <- read("Table3.txt")
v <- read("TableA14.txt")
ref <- readLines("data/deposit/TableA14.txt", warn = FALSE)
row <- function(x, label, offset = 0L) {
  i <- which(startsWith(x, label))
  stopifnot(length(i) == 1)
  s <- x[i + offset]
  as.numeric(regmatches(s, gregexpr("-?[0-9]+[.]?[0-9]*", s))[[1]])
}
interaction <- "Reserved 2017 * Women respondent"
stopifnot(
  identical(row(a, "Interaction"), c(.001, .077, -.003)),
  identical(row(a, "Interaction", 1), rep(.028, 3)),
  identical(tail(row(b, interaction), 1), .077), identical(row(b, interaction, 1), .037),
  identical(row(b, "Women respondent"), -.157),
  identical(row(b, "Reserved 2017  "), c(2017, -.003, -.039))
)
print(data.frame(published = .064, run = tail(row(b, "WB p-values"), 1)))
print(data.frame(deposited = row(ref, "Wild bootstrap"), run = row(v, "Wild bootstrap")))
print(which(ref != v))
