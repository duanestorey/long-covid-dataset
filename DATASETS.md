# Datasets

Processed data (expression tables, clonotypes, pathway scores, QC) is in this repository. Raw data (FASTQ reads, alignments) is not published here and is available to researchers on request: [open a data request](https://github.com/duanestorey/long-covid-dataset/issues/new/choose).

Each dataset folder has a `README.md` (what it is and how it was produced), a `MANIFEST.csv` (every file with its size and SHA-256) and a `SHA256SUMS` file. Verify the files in a sample folder:

```
sha256sum -c SHA256SUMS          # Linux
shasum -a 256 -c SHA256SUMS      # macOS
```

| Dataset | Date | Type | Data in this repo | Size | Folder |
|---|---|---|---|---|---|
| [Blood RNA-seq](omics/rna-seq/) | 2025-10 → 2026-10 | 14 samples: whole blood (Amatica, Novogene; ribo-depleted total RNA) and PBMC (Plasmidsaurus; poly-A) | processed tables (TSV + JSON Lines) | ~165 MB | `omics/rna-seq/` |

HLA typing (from whole-genome sequencing, confirmed by the RNA-seq samples) is summarised in [`PATIENT.md`](PATIENT.md#hla-typing).
