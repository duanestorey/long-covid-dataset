-- 06 · Pathway activity in RNA vs inflammation markers in blood tests
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/06_pathways_and_inflammation.sql
-- Pathway and TF scores are single-sample methods (rank genes within each sample; no control cohort),
-- so read them as within-provider trends, not absolute levels.
-- Hallmark ssGSEA scores are raw (unnormalized) enrichment scores, in the thousands.
-- 2026-06-01 is the shallowest library (4.4 M reads), so treat its scores with care.

-- Inflammation and interferon Hallmark scores per sample
PIVOT (SELECT h.collection_date, s.provider, replace(h.pathway, 'HALLMARK_', '') AS pathway,
              round(h.enrichment_score) AS score
       FROM rna_hallmark h JOIN rna_samples s USING (sample, collection_date)
       WHERE h.pathway IN ('HALLMARK_INTERFERON_ALPHA_RESPONSE', 'HALLMARK_INTERFERON_GAMMA_RESPONSE',
                           'HALLMARK_INFLAMMATORY_RESPONSE', 'HALLMARK_TNFA_SIGNALING_VIA_NFKB',
                           'HALLMARK_IL6_JAK_STAT3_SIGNALING', 'HALLMARK_COMPLEMENT'))
ON pathway USING first(score) ORDER BY provider, collection_date;

-- RNA inflammatory response vs the nearest CRP (mg/L) and serum IL-6
SELECT p.rna_date, p.provider,
       round(max(h.enrichment_score)) AS inflammatory_response_score,
       max(p.value_std) FILTER (WHERE p.analyte_id = 'crp') AS crp_mg_l,
       max(p.value_num) FILTER (WHERE p.analyte_id = 'il6') AS serum_il6_pg_ml
FROM rna_lab_pairs p
JOIN rna_hallmark h ON h.sample = p.sample AND h.pathway = 'HALLMARK_INFLAMMATORY_RESPONSE'
WHERE p.analyte_id IN ('crp', 'il6')
GROUP BY ALL ORDER BY p.provider, p.rna_date;

-- Signalling activity (PROGENy) over time: JAK-STAT, NFkB, TNFa
PIVOT (SELECT g.collection_date, s.provider, g.source AS pathway, round(g.score, 2) AS score
       FROM rna_progeny g JOIN rna_samples s USING (sample, collection_date)
       WHERE g.source IN ('JAK-STAT', 'NFkB', 'TNFa'))
ON pathway USING first(score) ORDER BY provider, collection_date;

-- Transcription factors most consistently active across samples
SELECT source AS tf, count(*) AS samples, round(avg(score), 2) AS mean_score,
       count(*) FILTER (WHERE p_value < 0.05) AS significant_in
FROM rna_tf GROUP BY 1 HAVING samples >= 10 ORDER BY mean_score DESC LIMIT 15;
