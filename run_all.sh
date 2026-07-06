#!/bin/bash
set -euo pipefail
Rscript download_raw_1.R        # GSE279498 HKC045 triplet -> $LOCAL_CHUNG_2024_DATA_DIR/raw/
Rscript create_grna_matrix_2.R  # extract guides          -> $LOCAL_CHUNG_2024_DATA_DIR/processed/grna_matrix.rds
