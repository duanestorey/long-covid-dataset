-- 12 · Everything at once: one row per RNA sample combining ~20 RNA-seq and blood-test features
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/12_everything_at_once.sql
--
-- This example shows off what DuckDB can do with plain files: it reads ~1 million rows from dozens of
-- compressed JSON Lines files (gene expression, clonotypes, pathways, transposable elements, mitochondria,
-- cell-type estimates, lab results) and combines them in one query, in about a second on a laptop.
-- DuckDB features used: ASOF JOIN, PIVOT, window functions (LAG, z-scores), QUALIFY, FILTER, list/struct
-- aggregation, and a correlation matrix with UNPIVOT.
--
-- n = 14 samples from three providers that differ in specimen and library prep: compare WITHIN a provider.
-- Runs in about 0.4 s on an Apple M4 laptop (DuckDB 2.0), reading the compressed files directly.
-- The correlations at the end are hypothesis-generating at best.

.timer on

-- 1 ─ RNA features per sample ────────────────────────────────────────────────────────────────────────
CREATE OR REPLACE TEMP TABLE rna_features AS
WITH
genes AS (                        -- antiviral and cytokine genes, protein-coding-normalised TPM
  SELECT sample,
    avg(ln(tpm_pc + 1) / ln(2)) FILTER (WHERE gene IN ('IFI27','IFI44L','IFIT1','ISG15','RSAD2','SIGLEC1')) AS isg_score,
    avg(ln(tpm_pc + 1) / ln(2)) FILTER (WHERE gene IN ('OAS1','OAS2','OAS3','OASL','MX1','MX2'))            AS oas_mx_score,
    max(tpm_pc) FILTER (WHERE gene = 'RNASEL') / nullif(max(tpm_pc) FILTER (WHERE gene = 'ABCE1'), 0)        AS rnasel_abce1_ratio,
    max(tpm_pc) FILTER (WHERE gene = 'IL1B')   AS il1b_tpm,
    max(tpm_pc) FILTER (WHERE gene = 'TNF')    AS tnf_tpm,
    max(tpm_pc) FILTER (WHERE gene = 'CXCL8')  AS cxcl8_tpm,
    max(tpm_pc) FILTER (WHERE gene = 'PDCD1')  AS pdcd1_tpm,
    max(tpm_pc) FILTER (WHERE gene = 'LAG3')   AS lag3_tpm,
    avg(ln(tpm_pc + 1) / ln(2)) FILTER (WHERE gene IN ('TSC22D3','FKBP5','DUSP1','PER1','KLF9','ZBTB16')) AS glucocorticoid_score
  FROM rna_genes GROUP BY sample),
hallmark AS (
  PIVOT (SELECT sample, replace(lower(pathway), 'hallmark_', 'hm_') AS pathway, enrichment_score FROM rna_hallmark
         WHERE pathway IN ('HALLMARK_INTERFERON_ALPHA_RESPONSE', 'HALLMARK_INFLAMMATORY_RESPONSE', 'HALLMARK_OXIDATIVE_PHOSPHORYLATION'))
  ON pathway USING first(enrichment_score)),
tcr AS (                          -- TCR beta repertoire: clonality and the dominant clone
  SELECT sample,
         1 - (-sum(p * ln(p))) / ln(count(*))           AS trb_clonality,
         arg_max(cdr3aa, p)                             AS top_trb_clone,
         max(p) * 100                                   AS top_trb_clone_pct
  FROM (SELECT sample, cdr3aa, count / sum(count) OVER (PARTITION BY sample) AS p
        FROM rna_clonotypes WHERE chain = 'TRB')
  GROUP BY sample),
herv AS (                         -- HERV-K and HERV-W per million transposable-element reads
  SELECT sample,
         1e6 * sum(count) FILTER (WHERE transcript = 'HERVK-int') / sum(count)                    AS hervk_per_m_te,
         1e6 * sum(count) FILTER (WHERE transcript IN ('HERV17-int', 'LTR17')) / sum(count)       AS hervw_per_m_te
  FROM rna_te GROUP BY sample),
cells AS (                        -- quanTIseq estimates (rough composition only: see example 05)
  SELECT sample,
         sum(pct) FILTER (WHERE cell_type ILIKE 'Neutrophil%')                           AS neutrophil_est_pct,
         sum(pct) FILTER (WHERE regexp_matches(cell_type, '^(T cell|B cell|NK cell)'))   AS lymphocyte_est_pct
  FROM rna_cell_types WHERE method = 'quanTIseq' GROUP BY sample)
SELECT s.sample, s.collection_date, s.provider, s.specimen,
       genes.* EXCLUDE (sample), hallmark.* EXCLUDE (sample), tcr.* EXCLUDE (sample),
       herv.* EXCLUDE (sample), m.mitonuclear_ratio, cells.* EXCLUDE (sample)
FROM rna_samples s
LEFT JOIN genes    USING (sample)
LEFT JOIN hallmark USING (sample)
LEFT JOIN tcr      USING (sample)
LEFT JOIN herv     USING (sample)
LEFT JOIN rna_mito m USING (sample)
LEFT JOIN cells    USING (sample);

-- 2 ─ Lab features: the most recent result on or before each RNA sample (ASOF JOIN), within 14 days ─────
CREATE OR REPLACE TEMP TABLE lab_series AS
SELECT analyte_id, date, coalesce(value_std, value_num) AS v, source
FROM results
WHERE analyte_id IN ('crp', 'il6', 'ferritin', 'lymphocytes_abs', 'neutrophils_abs', 'ldh',
                     'sars_cov2_spike_igg', 'sars_cov2_igm', 'pd1_cd8_pct', 'lag3_cd8_pct', 'cortisol')
  AND coalesce(value_std, value_num) IS NOT NULL;

CREATE OR REPLACE TEMP TABLE lab_features AS
PIVOT (
  SELECT r.sample, l.analyte_id, l.v
  FROM rna_samples r
  CROSS JOIN (SELECT DISTINCT analyte_id FROM lab_series) a
  ASOF JOIN lab_series l ON l.analyte_id = a.analyte_id AND r.collection_date >= l.date
  WHERE date_diff('day', l.date, r.collection_date) <= 14)
ON 'lab_' || analyte_id USING first(v);

-- 3 ─ The combined table: every sample, ~30 features, plus change since the previous sample (same provider)
CREATE OR REPLACE TEMP TABLE combined AS
SELECT f.*, l.* EXCLUDE (sample),
       isg_score - lag(isg_score) OVER w                  AS isg_change_since_prev,
       (isg_score - avg(isg_score) OVER p) / nullif(stddev_samp(isg_score) OVER p, 0) AS isg_z_within_provider
FROM rna_features f LEFT JOIN lab_features l USING (sample)
WINDOW w AS (PARTITION BY provider ORDER BY collection_date),
       p AS (PARTITION BY provider);

SELECT collection_date, provider,
       round(isg_score, 2) AS isg, round(isg_z_within_provider, 1) AS isg_z, round(oas_mx_score, 2) AS oas_mx,
       round(rnasel_abce1_ratio, 2) AS rnasel_abce1, round(trb_clonality, 3) AS tcr_clonality,
       round(hervk_per_m_te) AS hervk, round(mitonuclear_ratio, 3) AS mito,
       lab_crp AS crp_mg_l, lab_il6 AS il6_pg_ml, lab_ferritin AS ferritin, lab_lymphocytes_abs AS lymph_10e9_l,
       lab_lag3_cd8_pct AS lag3_cd8_pct
FROM combined ORDER BY provider, collection_date;

-- 4 ─ Correlation matrix: every RNA feature vs every lab feature, whole-blood Novogene samples only
--     (one provider, so library differences don't drive the result). Sorted by strength.
--     CAUTION: with n = 4–6 samples and ~130 feature pairs, |r| of 0.8–0.97 arises by chance all the time
--     (with n = 4, even r = 0.95 is not significant after multiple testing). This shows the technique;
--     the specific pairs are at best leads to check against more data.
WITH novo AS (SELECT * FROM combined WHERE provider = 'Novogene'),
rna_long AS (UNPIVOT (SELECT sample, isg_score, oas_mx_score, rnasel_abce1_ratio, il1b_tpm, tnf_tpm, cxcl8_tpm,
                             glucocorticoid_score, hm_interferon_alpha_response, hm_inflammatory_response,
                             trb_clonality, hervk_per_m_te, mitonuclear_ratio FROM novo)
             ON COLUMNS(* EXCLUDE (sample)) INTO NAME rna_feature VALUE rna_value),
lab_long AS (UNPIVOT (SELECT sample, COLUMNS('^lab_') FROM novo)
             ON COLUMNS(* EXCLUDE (sample)) INTO NAME lab_feature VALUE lab_value)
SELECT rna_feature, replace(lab_feature, 'lab_', '') AS lab_feature, count(*) AS n,
       round(corr(rna_value, lab_value), 2) AS r
FROM rna_long JOIN lab_long USING (sample)
WHERE rna_value IS NOT NULL AND lab_value IS NOT NULL
GROUP BY ALL HAVING n >= 4
ORDER BY abs(r) DESC NULLS LAST LIMIT 20;

-- Tip: for repeated analysis, convert once to Parquet (about 0.4 s) and queries become ~30x faster:
--   COPY (SELECT * FROM rna_genes) TO 'rna_genes.parquet' (FORMAT parquet);
