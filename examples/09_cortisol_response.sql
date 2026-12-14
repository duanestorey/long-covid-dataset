-- 09 · Cortisol and the glucocorticoid response in blood
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/09_cortisol_response.sql
--
-- Hypothesis: low or blunted cortisol has been reported in long COVID (e.g. Klein et al., Nature 2023).
-- Serum cortisol shows the hormone level; glucocorticoid-induced genes in blood cells show whether the
-- tissue is "seeing" it. Cortisol varies strongly by time of day: compare morning draws only.
-- n = 1: hypothesis-generating only.

-- Serum cortisol results with the reference range the lab applied (morning ranges where stated)
SELECT r.date, r.value, r.unit, r.reference_range, r.flag, r.source, rec.collection_time
FROM results r JOIN records rec ON rec.id = r.record_id
WHERE r.analyte_id = 'cortisol' ORDER BY r.date;

-- Glucocorticoid-responsive genes over time (TSC22D3 = GILZ, FKBP5, DUSP1, PER1, KLF9, ZBTB16)
PIVOT (SELECT collection_date, provider, gene, round(tpm_pc, 1) AS tpm_pc FROM rna_genes
       WHERE gene IN ('TSC22D3', 'FKBP5', 'DUSP1', 'PER1', 'KLF9', 'ZBTB16'))
ON gene USING first(tpm_pc) ORDER BY provider, collection_date;

-- A simple glucocorticoid-response score per sample (mean log2 TPM+1 of the six genes),
-- next to the nearest cortisol result if one was drawn within 3 days
WITH gc AS (
  SELECT sample, collection_date, provider, round(avg(ln(tpm_pc + 1) / ln(2)), 3) AS gc_response_score
  FROM rna_genes WHERE gene IN ('TSC22D3', 'FKBP5', 'DUSP1', 'PER1', 'KLF9', 'ZBTB16') GROUP BY ALL)
SELECT gc.collection_date, gc.provider, gc.gc_response_score,
       p.value AS serum_cortisol, p.unit, p.lab_date, p.source
FROM gc LEFT JOIN rna_lab_pairs p ON p.sample = gc.sample AND p.analyte_id = 'cortisol'
ORDER BY gc.provider, gc.collection_date;
