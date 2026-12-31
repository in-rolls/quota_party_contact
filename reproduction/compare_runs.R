# Compare every line before isolating Monte Carlo variation in the printed tables.
runs <- commandArgs(trailingOnly = TRUE)
stopifnot(length(runs) == 3L)
files <- lapply(runs, list.files, pattern = "[.]txt$")
stopifnot(
  length(files[[1]]) == 16L, identical(files[[1]], files[[2]]),
  identical(files[[1]], files[[3]])
)
compare <- function(file) {
  tables <- lapply(file.path(runs, file), readLines, warn = FALSE)
  stopifnot(length(unique(lengths(tables))) == 1L)
  changed <- which(tables[[1]] != tables[[2]] | tables[[1]] != tables[[3]])
  if (!length(changed)) {
    return(NULL)
  }
  stopifnot(length(changed) == 1L)
  rows <- vapply(tables, function(x) x[changed], character(1))
  stopifnot(all(grepl("^(WB|Wild bootstrap) p-values", rows)))
  values <- lapply(rows, function(x) {
    scan(
      text = sub("^.*p-values", "", x),
      quiet = TRUE
    )
  })
  stopifnot(length(unique(lengths(values))) == 1L, all(is.finite(unlist(values))))
  data.frame(
    table = file, line = changed, column = seq_along(values[[1]]),
    first = values[[1]], second = values[[2]], locked = values[[3]]
  )
}
out <- do.call(rbind, lapply(files[[1]], compare))
stopifnot(nrow(out) > 0)
write.csv(out, "reproduction/bootstrap_runs.csv", row.names = FALSE)
