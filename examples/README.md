# Examples

Runnable DuckDB queries showing how to use the lab results, RNA-seq and wearable data **together**. Each file is self-contained and uses the ready-made views in `data/longcovid.duckdb` (defined in [`data/views.sql`](../data/views.sql) and, for wearables, [`data/views_wearables.sql`](../data/views_wearables.sql)).

```sh
# from the repository root
duckdb -readonly data/longcovid.duckdb < examples/03_cytokines_blood_vs_rna.sql
```

| File | What it shows |
|---|---|
| [`01_labs_basics.sql`](01_labs_basics.sql) | What was measured; one marker across all labs in standard units; several markers per date; assay-specific tests; most frequently abnormal tests |
| [`02_rna_basics.sql`](02_rna_basics.sql) | RNA samples and QC; a gene over time; an interferon-gene panel; rank-based comparison across providers; mitochondrial/nuclear ratio |
| [`03_cytokines_blood_vs_rna.sql`](03_cytokines_blood_vs_rna.sql) | Serum cytokines (IL-6, IL-1β, TNF…) next to the same genes' expression, matched by date; IL-6/JAK/STAT3 pathway score vs serum IL-6 |
| [`04_tcr_bcr_repertoire.sql`](04_tcr_bcr_repertoire.sql) | T- and B-cell receptor clonotypes per chain; TCR diversity and clonality over time; clones persisting across timepoints; overlap between consecutive samples |
| [`05_immune_cells_vs_cbc.sql`](05_immune_cells_vs_cbc.sql) | RNA-estimated cell types vs the measured blood differential and flow-cytometry NK cells |
| [`06_pathways_and_inflammation.sql`](06_pathways_and_inflammation.sql) | Interferon and inflammation pathway scores vs CRP and serum IL-6; signalling (PROGENy) and transcription-factor activity over time |

**Hypothesis-driven examples:** each opens with the long COVID hypothesis it explores. With n = 1 they generate hypotheses rather than test them.

| File | Hypothesis | Combines |
|---|---|---|
| [`07_immune_exhaustion.sql`](07_immune_exhaustion.sql) | Chronic stimulation exhausts T and NK cells | PD-1, TIGIT, LAG-3, CTLA-4 on CD8/NK/Tregs (flow cytometry) with `PDCD1`, `TIGIT`, `LAG3`, `CTLA4`, `HAVCR2`, `TOX` expression and TCR clonality |
| [`08_sars_cov2_persistence.sql`](08_sars_cov2_persistence.sql) | Persistent SARS-CoV-2 antigen keeps the immune system engaged | Spike/N IgG, IgM and SARS-CoV-2-specific T-cell/NK responses with the interferon-stimulated gene score |
| [`09_cortisol_response.sql`](09_cortisol_response.sql) | Low or blunted cortisol | Morning serum cortisol with glucocorticoid-responsive genes (`TSC22D3`/GILZ, `FKBP5`, `DUSP1`, `PER1`…) |
| [`10_herv_expression.sql`](10_herv_expression.sql) | Endogenous retroviruses (HERV-W, HERV-K) are reactivated | HERV loci and ERV families over time with CRP and serum IL-6 |
| [`13_wearables_basics.sql`](13_wearables_basics.sql) | *Wearables:* what the watches recorded | Coverage per device; monthly resting HR, HRV and sleep; the year before vs after the infection (same Garmin); daily HR profile; a hypnogram; an ECG trace |
| [`14_wearables_with_labs.sql`](14_wearables_with_labs.sql) | Sleep, resting HR and HRV move with inflammation and blood counts | Sleep the night before each draw with CRP, IL-6, WBC and lymphocytes; 7-day watch data vs CRP; day-by-day HR and HRV ±7 days around each CRP reading; higher- vs lower-CRP profiles; correlations; the week before each RNA-seq sample |
| [`15_wearables_treatment_periods.sql`](15_wearables_treatment_periods.sql) | Treatments and illness phases show up in heart rate, HRV and sleep | Before infection, acute phase, the 2026 antiviral protocol and bisoprolol, with weekly CRP and IL-6 |
| [`16_activity_vitals_with_labs.sql`](16_activity_vitals_with_labs.sql) | Activity falls after infection; exertion precedes crashes; breathing and temperature rise with inflammation | Daily steps by year; the 3 days after big-activity days; the night before each draw (respiratory rate, SpO2, wrist temperature) with CRP, IL-6 and WBC; nights with raised wrist temperature and CRP that week |
| [`12_everything_at_once.sql`](12_everything_at_once.sql) | *Showcase:* what DuckDB can do | ~30 features per RNA sample (antiviral/OAS genes, cytokines, ISG and glucocorticoid scores, pathways, TCR clonality, HERVs, mitochondria, cell estimates) with the nearest labs via ASOF JOIN, change since previous sample, within-provider z-scores, and an RNA × labs correlation matrix. ~1 M rows in ~0.4 s |

## Views used

| View | Contents |
|---|---|
| `results` / `results_all` | Lab results without / with lab re-prints of earlier values |
| `series` | Comparable lab results in standard units, one row per date and lab |
| `analytes`, `out_of_range`, `il6`, `crp`, `covid_antibodies`, `records` | Lab catalogue, abnormal results, shortcuts, full documents |
| `rna_samples` | One row per RNA sample with provider, specimen and QC |
| `rna_genes` | Gene-level TPM and counts, all samples |
| `rna_clonotypes` | TCR/BCR clonotypes (TRUST4) |
| `rna_cell_types` | Immune cell-type estimates: quanTIseq for every sample, plus ABIS for PBMC samples |
| `rna_hallmark`, `rna_progeny`, `rna_tf` | Pathway, signalling and transcription-factor scores |
| `rna_mito` | Mitochondrial vs nuclear OXPHOS expression |
| `rna_te`, `rna_te_families` | Transposable elements incl. endogenous retroviruses, per element and per family |
| `rna_isg_score` | Interferon-stimulated gene score per sample (mean log2 TPM+1 of six ISGs) |
| `rna_lab_pairs` | Every RNA sample paired with every lab result drawn within 3 days |
| `wearable_daily`, `wearable_hr_hourly`, `wearable_hrv` | Watch heart rate (daily and hourly), resting HR and HRV readings |
| `wearable_sleep`, `wearable_sleep_stages` | Sleep per night (duration, core/deep/REM/awake) and every stage segment |
| `wearable_ecg`, `wearable_ecg_samples` | Apple Watch ECG recordings and their 512 Hz waveforms |
| `wearable_lab_days` | Each lab draw date with the 7-day resting HR and HRV before it |
| `wearable_activity`, `wearable_activity_hourly` | Steps, active energy and exercise minutes per day and hour |
| `wearable_respiratory_rate`, `wearable_spo2`, `wearable_wrist_temp`, `wearable_nightly_vitals` | Breathing, blood oxygen and wrist temperature during sleep; one row per night with all of them |

## Things to keep in mind
- **Compare RNA samples within a provider.** Amatica and Novogene sequenced whole blood (ribo-depleted); Plasmidsaurus sequenced PBMC (poly-A, which excludes neutrophils). Across providers, use ranks or batch-aware methods.
- **Cytokines and antibodies in the labs are assay-specific:** compare within one lab and unit.
- **RNA-derived cell fractions and pathway scores are relative**, within-sample estimates; use them for trends, not absolute levels.
- **Use `results`, not `results_all`, for counting**, so lab re-prints aren't double-counted.

## Performance

On an Apple M4 laptop with DuckDB 2.0, reading the compressed files directly (no import step):

| Query | Rows | Time |
|---|---|---|
| All lab results | 5,994 | 0.09 s |
| All gene expression, 14 samples | 855,050 | 0.3 s |
| All transcripts, 14 samples | 3,527,370 | 0.4 s |
| Example 12 (everything at once) | ~1 M read | 0.4 s |

For repeated analysis, convert once to Parquet (`COPY (SELECT * FROM rna_genes) TO 'rna_genes.parquet' (FORMAT parquet);`, ~0.4 s, 16 MB): the same queries then take milliseconds.

Querying outside DuckDB? Every RNA table also exists as TSV, and every lab result is in `labs/results.csv`.
