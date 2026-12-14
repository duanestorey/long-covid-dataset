-- 10 · Endogenous retroviruses (HERVs): the "dark genome" over time
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/10_herv_expression.sql
--
-- Hypothesis: human endogenous retroviruses, normally silent, are reactivated by viral infection and
-- inflammation. HERV-W and HERV-K have been reported as elevated in long COVID and ME/CFS.
-- Counts are normalised per million transposable-element reads in each sample. Library prep strongly
-- affects TE detection (ribo-depleted total RNA keeps far more of it than poly-A): compare within a provider.
-- n = 1: hypothesis-generating only.

-- Key HERV loci per sample, per million TE reads
-- (HERV-W: HERV17-int, LTR17 · HERV-K/HML-2: HERVK-int · HERV-H: HERVH-int)
WITH tot AS (SELECT sample, sum(count) AS te_reads FROM rna_te GROUP BY sample)
PIVOT (SELECT t.collection_date, s.provider, t.transcript,
              round(t.count * 1e6 / tot.te_reads, 1) AS per_million_te
       FROM rna_te t JOIN tot USING (sample) JOIN rna_samples s USING (sample)
       WHERE t.transcript IN ('HERV17-int', 'LTR17', 'HERVK-int', 'HERVH-int', 'HERVK9-int'))
ON transcript USING first(per_million_te) ORDER BY provider, collection_date;

-- ERV families as a share of all TE reads, with the nearest CRP and serum IL-6 (±3 days)
WITH fam AS (
  SELECT sample, collection_date,
         round(100 * sum(count) FILTER (WHERE repFamily = 'ERVK') / sum(count), 3) AS ervk_pct,
         round(100 * sum(count) FILTER (WHERE repFamily = 'ERV1') / sum(count), 3) AS erv1_pct
  FROM rna_te_families GROUP BY ALL)
SELECT f.collection_date, s.provider, f.ervk_pct, f.erv1_pct,
       max(p.value_std) FILTER (WHERE p.analyte_id = 'crp') AS crp_mg_l,
       max(p.value_num) FILTER (WHERE p.analyte_id = 'il6') AS serum_il6
FROM fam f JOIN rna_samples s USING (sample)
LEFT JOIN rna_lab_pairs p ON p.sample = f.sample AND p.analyte_id IN ('crp', 'il6')
GROUP BY ALL ORDER BY s.provider, f.collection_date;
