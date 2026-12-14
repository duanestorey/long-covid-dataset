-- 05 · Calibration: how well do RNA-seq cell-type estimates match measured blood counts?
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/05_immune_cells_vs_cbc.sql
--
-- Deconvolution (quanTIseq for every sample, ABIS for PBMC) estimates cell-type proportions from
-- expression. This dataset also has measured counts: the CBC differential and flow cytometry, often within
-- days of an RNA sample. Comparing them shows how far to trust the estimates.
--
-- Findings on this dataset:
--   * Levels are biased: in whole blood, neutrophils are overestimated by ~20 points and the CD4/CD8 ratio
--     is underestimated several-fold; PBMC lymphocyte shares are off by ~20 points.
--   * Over time, the estimates do not track the measured counts (r ≈ 0 within each cell type). Partly this
--     is the data: the counts barely change (neutrophils 63–73%, CD4/CD8 3.0–3.3) and there are only 4–6 pairs.
--   * A correlation pooled across cell types looks excellent (~0.9) only because cell types differ in
--     abundance. It says nothing about tracking. Avoid this trap.
--   * Fixing an upstream normalisation issue (tpm_pc) did not change these results: the gaps are properties of
--     signature-based deconvolution on these samples, not a pipeline bug.
-- Use RNA cell-type estimates for rough composition only; prefer the measured counts.
-- Whole blood (Amatica, Novogene) contains neutrophils; PBMC (Plasmidsaurus) excludes them.

-- Group RNA cell types into the categories the blood tests measure
CREATE OR REPLACE TEMP VIEW rna_groups AS
SELECT c.sample, s.collection_date, s.provider, s.specimen, c.method,
  sum(c.pct) FILTER (WHERE c.cell_type ILIKE 'Neutrophil%')                                    AS neut,
  sum(c.pct) FILTER (WHERE regexp_matches(c.cell_type, '^(T cell|B cell|NK cell)'))            AS lymph,
  sum(c.pct) FILTER (WHERE regexp_matches(c.cell_type, '^(Monocyte|Macrophage|Myeloid dendritic|Plasmacytoid dendritic)')) AS mono,
  sum(c.pct) FILTER (WHERE c.cell_type = 'NK cell')                                            AS nk,
  sum(c.pct) FILTER (WHERE c.cell_type LIKE 'T cell CD4%' OR c.cell_type = 'T cell regulatory (Tregs)') AS cd4,
  sum(c.pct) FILTER (WHERE c.cell_type LIKE 'T cell CD8%')                                     AS cd8
FROM rna_cell_types c JOIN rna_samples s USING (sample)
GROUP BY ALL;

-- Pair each RNA sample with the nearest blood count / flow panel (within 3 days)
CREATE OR REPLACE TEMP VIEW calib AS
WITH paired AS (
  SELECT g.*,
    arg_min(p.value_num, abs(p.days_apart)) FILTER (WHERE p.analyte_id = 'neutrophils_pct') AS lab_neut,
    arg_min(p.value_num, abs(p.days_apart)) FILTER (WHERE p.analyte_id = 'lymphocytes_pct') AS lab_lymph,
    arg_min(p.value_num, abs(p.days_apart)) FILTER (WHERE p.analyte_id = 'monocytes_pct')   AS lab_mono,
    arg_min(p.value_num, abs(p.days_apart)) FILTER (WHERE p.analyte_id = 'nk_pct')          AS lab_nk,
    arg_min(p.value_num, abs(p.days_apart)) FILTER (WHERE p.analyte_id = 'cd4_cd8_ratio')   AS lab_cd4_cd8
  FROM rna_groups g LEFT JOIN rna_lab_pairs p ON p.sample = g.sample GROUP BY ALL)
SELECT specimen, method, collection_date, 'neutrophils % of WBC' AS measure, neut AS rna, lab_neut AS lab FROM paired WHERE specimen = 'whole blood'
UNION ALL SELECT specimen, method, collection_date, 'lymphocytes % of WBC', lymph, lab_lymph FROM paired WHERE specimen = 'whole blood'
UNION ALL SELECT specimen, method, collection_date, 'monocytes % of WBC', mono, lab_mono FROM paired WHERE specimen = 'whole blood'
-- PBMC has no granulocytes: compare as a share of mononuclear cells (lymphocytes + monocytes)
UNION ALL SELECT specimen, method, collection_date, 'lymphocytes % of mononuclear', 100 * lymph / nullif(lymph + mono, 0),
                 100 * lab_lymph / (lab_lymph + lab_mono) FROM paired WHERE specimen = 'PBMC'
UNION ALL SELECT specimen, method, collection_date, 'NK % of lymphocytes', 100 * nk / nullif(lymph, 0), lab_nk FROM paired
UNION ALL SELECT specimen, method, collection_date, 'CD4/CD8 ratio', cd4 / nullif(cd8, 0), lab_cd4_cd8 FROM paired;

-- 1. Agreement per measure and method: tracking (r) and level error
SELECT specimen, measure, method,
       count(*)                       AS pairs,
       round(corr(rna, lab), 2)       AS r_over_time,
       round(avg(rna - lab), 1)       AS mean_bias_rna_minus_lab,
       round(avg(abs(rna - lab)), 1)  AS mean_abs_error
FROM calib WHERE rna IS NOT NULL AND lab IS NOT NULL
GROUP BY specimen, measure, method ORDER BY specimen, measure, method;

-- 2. The pooled-correlation trap: across cell types it looks great, within cell types it doesn't
SELECT specimen, method, count(*) AS pairs, round(corr(rna, lab), 2) AS r_pooled_across_cell_types
FROM calib WHERE rna IS NOT NULL AND lab IS NOT NULL AND measure LIKE '%\%%' ESCAPE '\'
GROUP BY specimen, method;

-- 3. Every pair side by side
SELECT measure, specimen, method, collection_date, round(rna, 2) AS rna_estimate, round(lab, 2) AS measured
FROM calib WHERE rna IS NOT NULL AND lab IS NOT NULL ORDER BY measure, specimen, method, collection_date;

-- 4. A transparent alternative: marker-gene ratios (protein-coding TPM) next to flow cytometry
SELECT p.rna_date, p.provider, p.value_num AS flow_cd4_cd8_ratio,
       round(sum(g.tpm_pc) FILTER (WHERE g.gene = 'CD4') /
             nullif(sum(g.tpm_pc) FILTER (WHERE g.gene IN ('CD8A', 'CD8B')) / 2, 0), 2) AS rna_CD4_to_CD8_genes
FROM rna_lab_pairs p JOIN rna_genes g ON g.sample = p.sample
WHERE p.analyte_id = 'cd4_cd8_ratio' AND g.gene IN ('CD4', 'CD8A', 'CD8B')
GROUP BY ALL ORDER BY p.provider, p.rna_date;
