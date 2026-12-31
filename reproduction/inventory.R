setwd("data/deposit")
scripts <- list.files(pattern = "\\.(R|do)$")
stopifnot(length(scripts) == 4)
for (f in grep("\\.R$", scripts, value = TRUE)) invisible(parse(f))
lines <- unlist(lapply(scripts, readLines, warn = FALSE))
paths <- function(dir) {
  hits <- regmatches(lines, gregexpr(paste0(dir, '/[^"]+'), lines))
  sort(unique(basename(unlist(hits))))
}
inputs <- paths("0_Data")
stopifnot(length(inputs) == 7, all(file.exists(inputs)))
for (f in inputs) {
  if (endsWith(f, ".rda")) {
    print(load(f, new.env()))
  } else {
    x <- switch(tools::file_ext(f),
      RDS = readRDS(f),
      csv = read.csv(f),
      dta = haven::read_dta(f)
    )
    stopifnot(nrow(x) > 0, ncol(x) > 0)
    cat(f, nrow(x), ncol(x), "\n")
  }
}
cat("Output references absent locally\n")
print(setdiff(paths("2_Output"), list.files()))
