# import-chung-2024

Import the **Chung et al. 2024** T-cell Perturb-seq dataset (sample HKC045) and produce the guides × cells
gRNA-count matrix used by the sceptre3 guide-assignment benchmarking (registry key `cd8_tcell`).

- **Study:** "Multi-Omics Atlas-Assisted Discovery of Transcription Factors for Selective T Cell State
  Programming." PMID 41639465.
- **Accession:** [GSE279498](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE279498) — the benchmarking
  uses sample **HKC045** (identified by exact `matrix.mtx.gz` size match among the series' samples).

## Pipeline
```sh
./run_all.sh   # download HKC045 mtx triplet -> raw/ ; extract guides -> processed/grna_matrix.rds
```
Paths via `~/.research_config` (`LOCAL_CHUNG_2024_DATA_DIR=$LOCAL_EXTERNAL_DATA_DIR"chung-2024/"`).

## Provenance / reproducibility
`create_grna_matrix_2.R` is a self-contained port of `parse_10x_mtx_guides.R`; run on the raw triplet it
reproduces the committed benchmarking `grna_matrix.rds` **byte-identically**. Distribute via
`hpcc push/pull CHUNG_2024`.
