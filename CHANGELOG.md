# Changelog

All notable changes to this dataset. Versions follow [semantic versioning](https://semver.org/). **1.0.0** is the first public release. This is a living dataset: corrections and new data are expected, and changes that break existing queries are marked **Breaking**.

## [2.0.1]: 2026-12-19, new documents

Six new source documents; no changes to existing records, fields or IDs.

### Added
- `2021-08-30_Cardio-Stress_Bruce_Cardiavant`: treadmill exercise ECG (Bruce protocol), before the COVID-19 illness; negative for ischaemia. New record type `Cardio-Stress`, with summary values as results (`stress_*` analyte IDs).
- `2022-05-09_Imaging-CT_CoronaryAngio-CAC_Ascires`: coronary CT angiography with calcium score (Agatston 0, CAD-RADS 0). New analytes `cac_agatston` and `ct_radiation_dose`.
- `2026-12-05_Labs_CBC-HbA1c-Chem-CRP_LifeLabs`: blood count, HbA1c, electrolytes, creatinine, hs-CRP.
- `2026-12-07_Labs_CBC-Chem-Coag-Troponin_CanadaHosp` and `2026-12-07_Imaging-XR_Chest_CanadaHosp`: emergency department labs (including high-sensitivity troponin I) and chest X-ray for chest pain and shortness of breath.
- `2026-12-18_Labs_CBC-Ferritin-B12-Lipids-Liver_CanadaHosp`: blood count, ferritin (26 µg/L, flagged by the lab as probable iron deficiency), vitamin B12, HbA1c, chemistry, liver tests, lipids, TSH and urinalysis.

### Changed
- README statistics: 208 documents, 5,208 results (about 5,000 lab results across 513 lab tests), 138 tests measured on 10 or more days, 11 imaging studies, 5 physiological studies, 121 lab dates linked to watch data.

## [2.0.0]: 2026-12-16, wearables

A new data type: continuous watch data alongside the clinical records and RNA-seq. Nothing was removed or renamed; the major version marks the new dataset.

### Added
- **Wearables** (`wearables/`): heart rate from 2021-04-22 to 2026-12-14 (Garmin Instinct 2, then Apple Watch Ultra 2 from 2024-09-20 and Ultra 4 from 2026-12-04) and HRV (SDNN) from the Apple watches. Daily, hourly and per-reading tables in local time, with DuckDB views `wearable_daily`, `wearable_hr_hourly`, `wearable_hrv` and `wearable_lab_days` (defined separately in `data/views_wearables.sql`).
- **Sleep**: 1,760 nights (2021-04-23 to 2026-12-14) of watch-measured sleep with time per stage (core, deep, REM, awake) and every stage segment, in views `wearable_sleep` and `wearable_sleep_stages`. Garmin nights before 2023-09-12 have total sleep only.
- Examples 13–16: wearables basics, wearables with lab results and RNA-seq samples (including day-by-day heart rate and HRV around each CRP reading), wearables across illness and treatment periods, and activity and nightly vital signs with lab results.
- **Activity, breathing, blood oxygen and temperature**: daily and hourly steps, active energy and exercise minutes from 2021-04-01; respiratory rate (38,073 readings), SpO2 (18,605) and nightly wrist temperature (658 nights) from the Apple watches. Views `wearable_activity`, `wearable_activity_hourly`, `wearable_respiratory_rate`, `wearable_spo2`, `wearable_wrist_temp` and `wearable_nightly_vitals`.
- **Apple Watch ECGs**: 209 single-lead recordings (2024-09-20 to 2026-12-14) with Apple's classification and the full 512 Hz waveforms, in views `wearable_ecg` and `wearable_ecg_samples`.

### Changed
- README, AGENTS.md and `llms.txt` state that long COVID began in early 2024; records from 2020–2023 are prior history.
- `llms.txt` result count excludes invalid results (5,105).

## [1.0.0]: 2026-12-14, first public release

### Added
- Four Sanitas lab reports from January 2024 (acute phase): HbA1c and 24-hour urine protein immunofixation (2024-01-15); chemistry, lipids and thyroid (2024-01-19); cortisol and ACTH (2024-01-26); total and free PSA (2024-01-30). 20 new results; two new analytes in the test map (`total_t4`, `acth`).
- Holter ECG (2026-10-27) and transthoracic echocardiogram (2026-10-28) from IMED Colón, with Holter heart-rate variability and ectopy counts as results.
- `PATIENT.md`: rewritten with the patient's history before 2020, a dated symptom timeline, vaccinations, treatments, the 2026 treatment courses (with the RNA-seq samples mapped to them) and current medications.

### Changed
- Records from a British Columbia hospital: institution name generalised to "Canadian Hospital" and the source tag renamed `CGH` → `CanadaHosp` (10 records, e.g. `2024-06-25_Clinical-ER_CognitiveDecline_CanadaHosp`). **Breaking** for queries or links using the old `record_id`s.
- New `invalid` field on results. The Teletest IL-1β result from 2025-07-03 is marked invalid (the patient reports the sample was not collected properly); invalid results are excluded from the `results` view and trend files. **Breaking** for code that reads `data/results.jsonl` / `labs/results.csv` with a fixed column list.
- `derived_flag` is now empty when a result is a detection limit outside the range (e.g. IL-1β "<16" with an upper limit of 13.6), instead of H.
- 2024-02-15 emergency visit, 2024-02-15 head CT and 2024-02-17 discharge records: further patient redactions, with a correction note from the patient on the 2024-02-15 record.
- `Free/total PSA ratio` reported in % now converts to the standard ratio.
- README: "What's in it" summary of the dataset.
- RNA-seq 2026-03-31 and 2026-04-21 (Novogene) READMEs: note explaining why both report the same raw read count (101,347,076): separate libraries and runs, most likely a capped delivery.
- `rna_samples` (and so `rna_lab_pairs`) now uses the same provider names as the other RNA views (`Amatica Health`, `Novogene`, `Plasmidsaurus`). **Breaking** for queries that filtered on the lowercase names.
- `data/records.jsonl` / `records` view: `fasting` now carries the same derived status as the record front matter and results (`likely_fasting`, `stated_fasting`, `unknown`) instead of `not_stated`.
- `llms.txt` points to `AGENTS.md`, the data dictionary, the DuckDB database and the test map, and gives the result count excluding reprints.
- Docs open the database with `duckdb -readonly` (avoids lock conflicts with the MCP server and keeps the tracked file unchanged).
- DATASETS.md, README and CITATION.cff no longer describe external hosting or WGS/MRI datasets: processed data is in the repo, raw data on request. Removed the unused raw-data template.
- Removed a remaining collection-site code and branch name from 6 Synlab records.
- `CLAUDE.md` imports only `AGENTS.md`.

## 0.3.0: 2026-12-03, privacy pass and RNA-seq score fixes

**Repository history was consolidated into a single commit at this release.** Versions 0.1.0 and 0.2.0 are described below but are no longer available as git tags; use 0.3.0 or later.

### Changed
- **Privacy pass over all 196 records.** Removed or generalised details about third parties and identifying personal details: relatives' health (now "family history of premature cardiovascular disease" where relevant), living situation, occupation, nationality and residence history, collection-site street addresses and site codes (lab, city and country are kept), and some narrative passages in the 2024-02-17 discharge report. Removed text is marked `[redacted]` or summarised. An incidental, unrelated testicular workup was removed. Lab values are unchanged.
- Canadian location fields now read "British Columbia, Canada".
- 2024-02-17 discharge report: *ideas de perjuicio* is now translated as persecutory ideas.
- **RNA-seq TF and PROGENy scores recomputed** on log2 protein-coding TPM (all 14 samples). The previous input (log raw counts over all ~61k genes) made ~90% of TFs score positive in every sample, with an offset that depended on library type; now ~51–57% are positive. TF scores use a fixed seed, so they are reproducible. Values in `rna_tf` and `rna_progeny` changed.
- **Removed** `pre_rrna/position_profiles*` for the 7 Plasmidsaurus (single-end) samples: their fragment-end columns need read pairs and were all zero.
- `omics/rna-seq/README.md`: `junction_reads` undercounts spanning fragments in paired-end samples; compare `spanning_fraction` within a provider.

## 0.2.0: 2026-12-02, blood RNA-seq

### Added
- **Blood RNA-seq from 14 timepoints** (`omics/rna-seq/`, 2025-10 to 2026-10): whole blood (Amatica, Novogene; ribo-depleted total RNA) and PBMC (Plasmidsaurus; poly-A). Gene and transcript expression, immune cell-type estimates, TCR/BCR clonotypes (TRUST4), pathway, signalling and transcription-factor scores, transposable elements including HERVs, pre-rRNA processing, mitochondrial expression and QC, as TSV with typed JSON Lines sidecars. Each sample README links the lab records drawn within 3 days.
- **`tpm_pc`**: gene TPM renormalised over protein-coding genes. Use it for comparisons; raw `tpm` in whole blood is inflated by short non-coding RNAs.
- **DuckDB views over RNA-seq**: `rna_samples`, `rna_genes`, `rna_clonotypes`, `rna_cell_types`, `rna_hallmark`, `rna_progeny`, `rna_tf`, `rna_mito`, `rna_te`, `rna_te_families`, `rna_isg_score`, and `rna_lab_pairs` (each RNA sample with the lab results drawn within ±3 days).
- **`examples/`**: runnable queries combining labs and RNA-seq, including hypothesis-driven examples (immune exhaustion, SARS-CoV-2 persistence, cortisol response, HERV expression), a calibration of RNA cell-type estimates against measured blood counts, and an "everything at once" DuckDB showcase (~1 M rows combined in ~0.4 s).
- GitHub issue templates for data errors, data and commercial-use requests.
- `llms.txt` / `llms-full.txt` now describe the RNA-seq data.
- `data/DICTIONARY.md`: RNA-seq views section.

### Changed
- **Breaking:** `examples/explore.sql` replaced by numbered examples in `examples/`.
- Versioning switched to semantic versions (this changelog).
- RNA-seq processing (applies to every RNA file in this release):
  - Strandedness detected from the data for every sample. TE/HERV counts, transcript stability and pre-rRNA for Amatica, all Plasmidsaurus samples and 2026-05-26 now include antisense-strand reads; HERV values changed substantially for those samples.
  - ssGSEA scores are **raw (unnormalized) enrichment scores** over protein-coding genes, typically in the thousands, so they are on a common scale across samples.
  - 2026-06-01 (Plasmidsaurus) fully reprocessed: the Salmon library type was wrong for its single-end reads.
  - 2026-05-26 (Novogene) behaves as an unstranded library, unlike the other Novogene samples; its transcript table was requantified as unstranded (gene counts already used STAR's unstranded column).
- `data/longcovid.duckdb` is written in DuckDB's v1.2 storage format, so DuckDB 1.2 and later (not only 2.x) can open it.

### Not yet included
- RNase L pathway files: planned for a later release.

## 0.1.0: 2026-11-30, clinical records

First internal release.

- 196 English structured records (labs, imaging, clinical reports, 2020-12 to 2026-11), converted from redacted source documents and cross-checked against an independent extraction. Identifiers and clinicians' names removed.
- ~6,000 lab results in `labs/results.csv` and `data/results.jsonl`, mapped to 640 canonical analytes with standard units (`labs/test-map.md`); data dictionary in `data/DICTIONARY.md`.
- 288 per-test trend files and category overviews in `labs/trends/`.
- `PATIENT.md`: overview, timeline, key findings, HLA typing (WGS, confirmed by RNA-seq).
- DuckDB database of views (`data/longcovid.duckdb`), DuckDB MCP config (`.mcp.json`), `AGENTS.md` guide for AI assistants, `docs/using-with-ai.md`.
- Data-quality notes: Eurofins SARS-CoV-2 IgG AU/BAU unit mix-up (May–Nov 2026); reports that recorded the patient as female (`sex_range_caution`); a lab-mislabelled MCHC row; derived fasting status.
- Body-weight-related details removed at the patient's request.
- Licensed CC BY-NC 4.0; commercial use by request.

[2.0.1]: https://github.com/duanestorey/long-covid-dataset/releases/tag/v2.0.1
[2.0.0]: https://github.com/duanestorey/long-covid-dataset/releases/tag/v2.0.0
[1.0.0]: https://github.com/duanestorey/long-covid-dataset/releases/tag/v1.0.0
