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
| [Wearables](wearables/) | 2021-04 → 2026-12 | Heart rate (Garmin Instinct 2, then Apple Watch Ultra 2 and Ultra 4) and HRV (Apple Watch, from 2024-09); sleep duration and stages (1,760 nights); activity (from 2021-04); respiratory rate, SpO2 and wrist temperature (Apple, from 2024–2025); 209 single-lead ECG waveforms (2024-09 → 2026-12) | daily, hourly and per-reading tables (TSV), ECG waveforms (JSON Lines) | ~9 MB | `wearables/` |

HLA typing (from whole-genome sequencing, confirmed by the RNA-seq samples) is summarised in [`PATIENT.md`](PATIENT.md#hla-typing).
