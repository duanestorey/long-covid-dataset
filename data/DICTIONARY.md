# Data dictionary

Field definitions for [`labs/results.csv`](../labs/results.csv), [`data/results.jsonl`](results.jsonl) (one row per result; identical columns, JSONL is typed) and [`data/records.jsonl`](records.jsonl) (one object per source document).

All files are generated from the same canonical records; no file is edited by hand. Fields that are empty for a document are omitted from its markdown front matter.

## Results (`labs/results.csv`, `data/results.jsonl`)

One row per result printed on a source document.

| Field | Type | Description |
|---|---|---|
| `date` | date | Collection or examination date of this result (ISO `YYYY-MM-DD`). For re-printed earlier results, the original date. |
| `analyte_id` | string | Canonical analyte identifier across labs and languages (see [`labs/test-map.md`](../labs/test-map.md)). Absolute counts and percentages, and different specimens, have different IDs. |
| `test` | string | Standard English test name as recorded for this document. |
| `test_original` | string | Test name exactly as printed, in the original language. |
| `comparator` | string | `<`, `>`, `≤` or `≥` when the printed value has one; otherwise null. |
| `value_num` | number | Numeric part of `value`, or null when the value isn't a single number (e.g. `Negative`, `121/91`, `1:80`). |
| `value` | string | Result as printed (decimal commas converted to dots; thousands separators removed). |
| `unit` | string | Unit as printed (spelling normalised). |
| `value_std` | number | `value_num` converted to `std_unit` with the factor in the test map. Null for qualitative and assay-specific results. |
| `std_unit` | string | Standard unit for the analyte. |
| `assay_specific` | boolean | True where results from different labs or assays are **not** comparable (e.g. SARS-CoV-2 antibodies, viral serology, cytokines, Lp(a)). Compare these within one lab and unit only. |
| `ref_low`, `ref_high` | number | Applicable reference limits, resolved where the printed range depends on sex, age or time of day. |
| `range_type` | string | `reference` (normal range), `target` (guideline goal, e.g. lipids) or `none`. |
| `reference_range` | string | Reference range as printed. |
| `sex_range_caution` | boolean | True when the report recorded the (male) patient as female, or used female ranges, and the test has sex-specific ranges. Its range and flags may not apply. |
| `flag` | string | The lab's own flag: `H`, `L`, `Positive`, `Negative`, `Abnormal` (direction unknown) or null. |
| `flag_source` | string | `printed` (shown by the lab) or `inferred` (the lab prints no flags, so the range was compared during conversion). |
| `derived_flag` | string | Our comparison of `value_num` with `ref_low`/`ref_high`: `H`, `L`, `within`, `above_target`, `below_target`, or null. Independent of the lab flag. |
| `method_change` | boolean | The lab marks a change of method or technology for this test; values before and after may not be comparable. |
| `reprint` | boolean | An earlier result that a lab re-printed in a later report for comparison. **Exclude these** (`WHERE NOT reprint`) to avoid double counting; trend files use them only when no original report exists for that date. |
| `invalid` | boolean | A result marked invalid (e.g. the patient reports the sample was not collected properly); the reason is in `note`. Excluded from the `results` view and trend files; kept in `results_all` and `labs/results.csv`. |
| `dedupe_key` | string | `analyte_id|date|unit`, for spotting the same result reported more than once. |
| `panel` | string | Panel or section heading on the report. |
| `specimen` | string | Specimen (serum, plasma, whole blood, urine, CSF, …) when stated. |
| `method` | string | Method as printed, when stated. |
| `record_id` | string | Source document; its English record is `records/<record_id>.md`. |
| `type` | string | Document type (`Labs`, `Clinical-ER`, `Imaging-MRI`, …). |
| `source` | string | Short lab tag (`Eurofins`, `Teletest`, `Diagnostyka`, …). |
| `institution` | string | Laboratory, clinic or hospital name. |
| `sex_recorded` | string | Sex printed on that document (`male`, `female` or null). The patient is male; `female` marks a recording error. |
| `fasting` | string | `stated_fasting` / `stated_non_fasting`: stated on the report. `likely_fasting`: a lab draw with no statement, collected before 11:00 or with no time printed. This is **patient-reported**: he follows lab fasting instructions and about 95% of draws were first thing in the morning (43 of 52 printed lab collection times are 06:00–10:59). `unknown`: lab draws at 11:00 or later, and emergency or clinical visits. |
| `note` | string | Lab comment for this result, translated. |

## Records (`data/records.jsonl`, front matter of `records/*.md`)

| Field | Description |
|---|---|
| `id` | Document identifier: `YYYY-MM-DD_Type_Contents_Source[_Flag]`. `_Prelim` marks a preliminary report with no final available. |
| `date` / `report_date` / `collection_time` | Collection or examination date, report date, and collection time when printed. |
| `type`, `institution`, `source_tag`, `location`, `language` | Document type, issuer, short lab tag, city/country, original language. |
| `status` | `final` or `preliminary`. |
| `sex_recorded`, `ranges_sex` | Sex printed on the document; `ranges_sex: female` where no sex is printed but the ranges used are female ranges. |
| `fasting`, `method_changes` | Fasting status (see `fasting` above; shown in front matter only when known); tests the lab marks with a method change. |
| `translation_note` | Original language and whether a machine translation exists (not published). |
| `title`, `summary` | Short English title and factual 1–3 sentence summary. |
| `results[]` | The result rows (fields as above, before canonical mapping). |
| `sections[]` | Faithful English translations of the clinical text (history, findings, impression, plan…). Clinicians appear as roles; `[redacted]` marks text the patient chose to withhold. |
| `quality_notes[]` | Known problems in the source: wrong sex recorded, implausible units, lab labelling errors, unit mix-ups, ambiguous dates. Values are never changed; these notes explain how to read them. |

## Wearable views (`data/longcovid.duckdb`)

Defined in [`data/views_wearables.sql`](views_wearables.sql), separately from the lab and RNA-seq views, over the files in [`wearables/`](../wearables/README.md). Times are local wall-clock time (no UTC offset). `device` is `garmin_instinct2`, `apple_watch_ultra2` or `apple_watch_ultra4`: **compare within one device**.

| View | One row per | Columns |
|---|---|---|
| `wearable_daily` | day × device | `resting_hr` (watch's daily estimate, bpm), `hr_mean` / `hr_min` / `hr_max` (from raw samples), `hours_with_hr` (hours with any HR data; low = watch off), `hrv_sdnn_mean` (ms, Apple only), `hrv_n` (HRV readings that day) |
| `wearable_hr_hourly` | local hour × device | `date`, `hour` (0–23), `hr_mean`, `hr_min`, `hr_max`, `n_samples` |
| `wearable_hrv` | HRV reading | `local_time`, `device`, `hrv_sdnn_ms` (Apple SDNN; not comparable to Holter RMSSD) |
| `wearable_lab_days` | lab date × device | `lab_date`, `resting_hr_7d`, `hrv_sdnn_7d` (means over the 7 days up to the draw), `days_with_data` |
| `wearable_sleep` | night × device | `night` (wake-up date), `sleep_start`, `sleep_end` (local), `total_sleep_h`, `core_h` (light), `deep_h`, `rem_h`, `asleep_unstaged_h` (sleep without stages; Garmin before 2023-09-12), `awake_h`, `in_bed_h` (Garmin only) |
| `wearable_sleep_stages` | sleep-stage segment | `start`, `end` (local), `stage` (`core`, `deep`, `rem`, `awake`, `asleep_unstaged`, `in_bed`), `device`, `minutes` |
| `wearable_activity` | day | `steps`, `active_energy_kj`, `exercise_min` (Apple only, from 2024-09), `hours_with_data`. All sources merged and de-duplicated by Apple Health; no `device` |
| `wearable_activity_hourly` | local hour | `date`, `hour`, `steps`, `active_energy_kj`, `exercise_min` |
| `wearable_respiratory_rate` | reading | `local_time`, `device`, `breaths_per_min` (mostly during sleep) |
| `wearable_spo2` | reading | `local_time`, `device` (Apple watches or `pulse_oximeter`), `spo2_pct` |
| `wearable_wrist_temp` | night × device | `night` (wake-up date), `device`, `wrist_temp_c` (absolute °C; use changes from the patient's own median) |
| `wearable_nightly_vitals` | night × Apple device | `total_sleep_h`, `deep_h`, `rem_h`, `awake_h`, `resp_rate_mean`, `resp_n`, `spo2_mean`, `spo2_min`, `spo2_n`, `wrist_temp_c` (readings 18:00–12:00) |
| `wearable_ecg` | ECG recording | `ecg_id` (local start time; the key), `device`, `classification` (Apple's automated result), `avg_hr`, `sampling_hz` (512), `n_samples`, `duration_s` |
| `wearable_ecg_samples` | ECG sample | `ecg_id`, `t_s` (seconds from start), `voltage_uv` (single lead, µV) |

## RNA-seq views (`data/longcovid.duckdb`)

Views over the files in [`omics/rna-seq/`](../omics/rna-seq/README.md); file-level details, library preps and tool versions are in that README and each sample's README. Every view carries `sample` (folder name, `YYYY-MM-DD_Provider_specimen`) and `collection_date`. **Compare samples within a provider**: Amatica and Novogene are whole blood (ribo-depleted total RNA), Plasmidsaurus is PBMC (poly-A, no neutrophils).

| View | Columns | Notes |
|---|---|---|
| `rna_samples` | `provider`, `specimen`, `library_layout`, `raw_reads`, `q30_rate`, `duplication_rate`, `star_uniquely_mapped_pct`, `salmon_mapping_pct` | One row per sample (from `qc/qc.json`). |
| `rna_genes` | `provider`, `specimen`, `gene`, `ensembl_id`, `gene_type`, `tpm`, `tpm_pc`, `count` | **Use `tpm_pc`** (TPM renormalised over protein-coding genes). Raw `tpm` in whole blood is inflated by short non-coding RNAs. |
| `rna_cell_types` | `method`, `method_version`, `cell_type`, `pct`, `value`, `unit` | Immune cell-type estimates: quanTIseq (all samples, `unit = fraction`) and ABIS (PBMC, % of PBMC). `pct` puts both on a percentage scale. Rough composition only; compare within a method. |
| `rna_clonotypes` | `provider`, `specimen`, `count`, `frequency`, `cdr3nt`, `cdr3aa`, `v`, `d`, `j`, `c`, `chain` | TCR/BCR clonotypes (TRUST4). Repertoire depth is very low (hundreds of TRB reads per sample); only large clones are reliable. `frequency` is computed across all chains together: recompute per `chain` before comparing. |
| `rna_hallmark` | `pathway`, `enrichment_score` | ssGSEA, MSigDB Hallmark, over protein-coding genes. **Raw (unnormalized) enrichment scores, typically in the thousands**: on a common scale across samples, but sample type and library prep differ by provider. |
| `rna_progeny` | `source`, `score`, `p_value` | PROGENy signalling pathway activity (`source` = pathway); decoupleR multivariate linear model on log2 protein-coding TPM. |
| `rna_tf` | `source`, `score`, `p_value`, `key_tf` | CollecTRI transcription-factor activity (`source` = TF); decoupleR normalized weighted mean on log2 protein-coding TPM, fixed seed (reproducible). About half of TFs score positive in each sample. `key_tf` marks a short list of immune and metabolic TFs (e.g. STAT1, STAT3, NFKB1, IRF7, FOXP3, TBX21, HIF1A). |
| `rna_mito` | `mt_oxphos_tpm`, `nuclear_oxphos_tpm`, `mitonuclear_ratio` | Mitochondrially vs nuclear-encoded OXPHOS expression. |
| `rna_te`, `rna_te_families` | `transcript` / `repFamily`, `count` | Transposable-element read counts per element and per family, including HERVs. Raw counts: normalise within the sample (e.g. per million TE reads, as in `examples/10`). Library prep strongly affects TE detection. |
| `rna_isg_score` | `provider`, `isg_score` | Mean log2(`tpm_pc` + 1) of six interferon-stimulated genes (IFI27, IFI44L, IFIT1, ISG15, RSAD2, SIGLEC1). |
| `rna_lab_pairs` | `provider`, `rna_date`, `lab_date`, `days_apart`, then lab result fields as in Results | Each RNA sample joined to every lab result drawn within ±3 days (reprints and invalid results excluded). |

Pathway, activity and cell-type scores are single-sample estimates with no control cohort: use them for trends within a provider, not as absolute levels.
