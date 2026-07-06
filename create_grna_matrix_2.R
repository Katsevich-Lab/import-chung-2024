#!/usr/bin/env Rscript
# import-chung-2024 -- step 2: extract CRISPR Guide Capture from the 10x mtx triplet into a
# guides x cells gRNA-count matrix (processed/grna_matrix.rds). Registry key cd4... = cd8_tcell.
# Self-contained port of survey-import/parse_10x_mtx_guides.R.
suppressMessages({ library(Matrix) })
base <- .get_config_path("LOCAL_CHUNG_2024_DATA_DIR")
raw  <- paste0(base, "raw/"); out_dir <- paste0(base, "processed/")
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)
m    <- as(readMM(gzfile(file.path(raw, "matrix.mtx.gz"))), "CsparseMatrix")
feat <- read.delim(gzfile(file.path(raw, "features.tsv.gz")), header = FALSE, stringsAsFactors = FALSE)
bc   <- readLines(gzfile(file.path(raw, "barcodes.tsv.gz")))
ftype <- if (ncol(feat) >= 3) feat[[3]] else rep("Unknown", nrow(feat))
rownames(m) <- make.unique(as.character(feat[[1]])); colnames(m) <- bc
is_guide <- grepl("CRISPR Guide Capture|Guide Capture|CRISPR|gRNA|guide", ftype)
if (sum(is_guide) == 0) stop("no guide features matched")
grna <- as(m[is_guide, , drop = FALSE], "CsparseMatrix")
gid  <- if (ncol(feat) >= 2) feat[[2]][is_guide] else feat[[1]][is_guide]
rownames(grna) <- make.unique(as.character(gid)); storage.mode(grna@x) <- "double"
saveRDS(grna, file.path(out_dir, "grna_matrix.rds"))
write.csv(data.frame(id = feat[[1]][is_guide], name = gid, feature_type = ftype[is_guide]),
          file.path(out_dir, "guide_features.csv"), row.names = FALSE)
cat(sprintf("wrote %d guides x %d cells -> %sgrna_matrix.rds\n", nrow(grna), ncol(grna), out_dir))
