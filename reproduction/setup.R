# Follow the deposit's stargazer fix in a local library only.
dir.create("data/lib",showWarnings=FALSE,recursive=TRUE)
lib <- normalizePath("data/lib")
.libPaths(c(lib,.libPaths()))
lines <- readLines("data/deposit/2_DataAnalysis.R",warn=FALSE)
pkgs <- c(gsub("[()]","",sub("library","",grep("^library",lines,value=TRUE))),
          "fastDummies","optmatch","readxl","webshot2")
missing <- setdiff(pkgs,c(rownames(installed.packages()),"stargazer"))
if (length(missing)) install.packages(missing,lib=lib,repos="https://cran.r-project.org")
archive <- tempfile(fileext=".tar.gz")
download.file("https://cran.r-project.org/src/contrib/stargazer_5.2.3.tar.gz",archive)
stopifnot(startsWith(system2("shasum",c("-a","256",archive),stdout=TRUE),
 "208e9b48a11cf56ce142731c204f3d2bcb5b68719f84309a36362cd925414265"))
work <- tempfile()
dir.create(work)
untar(archive,exdir=work)
src <- file.path(work,"stargazer")
file <- file.path(src,"R","stargazer-internal.R")
code <- readLines(file)
stopifnot(grepl("length(s)",code[1995],fixed=TRUE))
code[1990] <- code[1995]
code[1995] <- ""
writeLines(code,file)
install.packages(src,lib=lib,repos=NULL,type="source")
stopifnot(all(pkgs %in% rownames(installed.packages())))
