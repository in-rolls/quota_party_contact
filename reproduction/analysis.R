# Execute the deposited analysis in isolation. All outputs remain local.
dir.create("data/derived", recursive = TRUE, showWarnings = FALSE)
.libPaths(c(normalizePath("data/patch"), .libPaths()))
stopifnot(file.exists("data/patch/stargazer/DESCRIPTION"))
scratch <- tempfile(tmpdir = normalizePath("data/derived"))
message("Local run directory: ", scratch)
dir.create(scratch)
for (folder in c("0_Data", "1_Scripts", "2_Output", "3_Log")) {
  dir.create(file.path(scratch, folder))
}
files <- list.files("data/deposit", pattern = "\\.(RDS|dta|csv|rda)$", full.names = TRUE)
stopifnot(all(file.copy(files, file.path(scratch, "0_Data"))))
lines <- readLines("data/deposit/2_DataAnalysis.R", warn = FALSE)
stopifnot(grepl("getActiveDocumentContext", lines[33]), grepl("setwd", lines[34]))
lines[33:34] <- ""
if ("--skip-pdf" %in% commandArgs(trailingOnly = TRUE)) {
  for (k in c(148, 2039)) {
    stopifnot(grepl("save_kable", lines[k]))
    lines[(k - 2):k] <- ""
  }
}
writeLines(lines, file.path(scratch, "1_Scripts", "analysis.R"))
setwd(file.path(scratch, "1_Scripts"))
source("analysis.R", local = new.env(parent = globalenv()))
print(list.files("../2_Output"))
