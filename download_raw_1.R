#!/usr/bin/env Rscript
# import-chung-2024 -- step 1: download raw data.
# Chung et al. 2024, "Multi-Omics Atlas-Assisted Discovery of Transcription Factors for Selective T Cell
# State Programming", GEO GSE279498. The benchmarking uses sample HKC045 (registry key cd8_tcell).
options(timeout = 60 * 60)
raw <- paste0(.get_config_path("LOCAL_CHUNG_2024_DATA_DIR"), "raw/")
dir.create(raw, recursive = TRUE, showWarnings = FALSE)
base <- "https://ftp.ncbi.nlm.nih.gov/geo/series/GSE279nnn/GSE279498/suppl/"
for (f in c("barcodes.tsv.gz", "features.tsv.gz", "matrix.mtx.gz")) {
  download.file(paste0(base, "GSE279498_HKC045_", f), file.path(raw, f), mode = "wb")
}
cat("downloaded HKC045 triplet ->", raw, "\n")
