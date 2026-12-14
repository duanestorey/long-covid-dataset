# Guide for AI assistants working with this repository

You are helping someone explore **one long COVID patient's medical data**: lab results, imaging and clinical reports (2020–2026), HLA typing, blood RNA-seq from 14 timepoints (2025–2026), and wearable data (heart rate, HRV, sleep and ECGs, 2021–2026). The patient published it for research. Read this before answering questions about the data.

## Start here
1. [`PATIENT.md`](PATIENT.md): who the patient is, the illness timeline, key findings and HLA typing. Read it first for context. **Long COVID began in early 2024** (after a December 2023 infection); records from 2020 to 2023 are prior history, not long COVID.
2. [`data/DICTIONARY.md`](data/DICTIONARY.md): what every column and field means.
3. For questions about values, **query the data**; don't scan markdown by eye:
   - With the DuckDB MCP server (configured in `.mcp.json`), query the views in `data/longcovid.duckdb`. Labs: `results`, `results_all`, `records`, `analytes`, `series`, `out_of_range`, `il6`, `crp`, `covid_antibodies`. RNA-seq: `rna_samples`, `rna_genes`, `rna_clonotypes`, `rna_cell_types`, `rna_hallmark`, `rna_progeny`, `rna_tf`, `rna_mito`, `rna_te`, `rna_te_families`, `rna_isg_score`, and `rna_lab_pairs` (each RNA sample with lab results within ±3 days). Wearables: `wearable_daily`, `wearable_hr_hourly`, `wearable_hrv`, `wearable_lab_days`, `wearable_sleep`, `wearable_sleep_stages`, `wearable_activity`, `wearable_activity_hourly`, `wearable_respiratory_rate`, `wearable_spo2`, `wearable_wrist_temp`, `wearable_nightly_vitals`, `wearable_ecg`, `wearable_ecg_samples` (Apple Watch single-lead ECG waveforms).
   - Without MCP: `duckdb -readonly data/longcovid.duckdb`, or read `data/results.jsonl` / `labs/results.csv` with any tool.
4. For one document in full (clinical narrative, imaging report), read `records/<record_id>.md`.
5. For a test over time with sources, read `labs/trends/<analyte_id>.md`.
6. For worked examples combining labs and RNA-seq, see `examples/` (start with `examples/README.md`). RNA-seq details: `omics/rna-seq/README.md` and each sample's README.

## Rules for correct answers
- **Check the current schema; don't assume it.** Formats, field names and `analyte_id`s may change between releases. Read `data/DICTIONARY.md` and `CHANGELOG.md` for the version in front of you (semantic versions; changes that break queries are marked **Breaking**).
- **Exclude reprints and invalid results.** Use the `results` view, or `WHERE NOT reprint AND NOT invalid`. Labs re-print earlier values in later reports (counting them double-counts), and a few results are marked `invalid` (reason in `note`).
- **Match on `analyte_id`, not the test name.** The same test has many names across labs and languages. Find IDs in the `analytes` view or `labs/test-map.md`.
- **Compare across labs only in standard units** (`value_std` / `std_unit`), and **never across labs when `assay_specific` is true**. That covers SARS-CoV-2 antibodies, viral serology, cytokines and Lp(a): compare those within one lab and unit only.
- **RNA-seq: compare samples within a provider.** Amatica/Novogene are whole blood (ribo-depleted); Plasmidsaurus is PBMC (poly-A, no neutrophils). Pathway scores and cell-type fractions are within-sample, relative estimates: use them for trends, not absolute levels.
- **Wearables: compare within one device.** Resting HR steps up at the Garmin → Apple Watch switch (2024-09-20) because of the device, HRV readings become much more frequent on the Ultra 4 (from 2026-12-04), and Garmin and Apple stage sleep very differently. See `wearables/README.md`.
- **Respect data-quality notes** (`quality_notes` in records). Known issues:
  - Eurofins SARS-CoV-2 spike IgG reports from May 2026 mix up AU and BAU. The apparent drop to ~200 BAU/mL is a reporting artifact.
  - Six reports recorded the (male) patient as female or used female ranges (`sex_range_caution = true`). Their flags may not apply.
  - Some flags are inferred because the lab printed none (`flag_source = 'inferred'`). `derived_flag` is our own range comparison.
  - `fasting = 'likely_fasting'` is patient-reported practice (morning draws), not printed on the report.
- **Distinguish the record from interpretation.** Report what the documents say, cite the `record_id`, and label your own interpretation as such. This is not medical advice; don't diagnose.
- **The February 2024 psychiatric discharge diagnosis is disputed by the patient.** See `PATIENT.md`, and present it that way.

## Privacy
Identifiers and clinicians' names were removed deliberately; clinicians appear as roles. **Do not attempt to identify, infer or look up** anyone mentioned or implied, including the treating clinicians, family members, or the patient's personal details beyond what is published. `[redacted]` marks text the patient chose to withhold: don't guess what it was.

## Citing
Cite the repository and release version (see `CITATION.cff`), and the `record_id` for specific values. License: CC BY-NC 4.0 (commercial use by request).
