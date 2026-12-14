-- 08 · Is something still stimulating the immune system? SARS-CoV-2 immunity vs interferon activity
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/08_sars_cov2_persistence.sql
--
-- Hypothesis: persistent SARS-CoV-2 antigen or RNA keeps the immune system engaged long after infection.
-- Signs would include ongoing antibody activity (IgM, rising IgG), SARS-CoV-2-specific T cells, and a
-- sustained type I interferon signature in blood. Antibody assays differ by lab: compare within one lab.
-- n = 1: hypothesis-generating only.

-- SARS-CoV-2 antibodies and T-cell responses over time (one lab and unit per series)
SELECT date, analyte_id, test, value, unit, source
FROM results
WHERE analyte_id LIKE 'sars_cov2%'
ORDER BY analyte_id, source, date;

-- SARS-CoV-2-specific T-cell and NK responses (spike vs nucleocapsid+membrane) as a pivot
PIVOT (SELECT date, analyte_id, value_num FROM results
       WHERE regexp_matches(analyte_id, '^sars_cov2_(tcell|nk)_'))
ON analyte_id USING first(value_num) ORDER BY date;

-- Interferon-stimulated gene score per RNA sample, with the nearest IgM and spike IgG (±3 days)
SELECT s.collection_date, s.provider, s.isg_score,
       max(p.value) FILTER (WHERE p.analyte_id = 'sars_cov2_igm') AS igm,
       max(p.value || ' ' || coalesce(p.unit, '') || ' (' || p.source || ')') FILTER (WHERE p.analyte_id = 'sars_cov2_spike_igg') AS spike_igg
FROM rna_isg_score s
LEFT JOIN rna_lab_pairs p ON p.sample = s.sample AND p.analyte_id IN ('sars_cov2_igm', 'sars_cov2_spike_igg')
GROUP BY ALL ORDER BY s.provider, s.collection_date;

-- The individual interferon-stimulated genes behind the score
PIVOT (SELECT collection_date, provider, gene, round(tpm_pc, 1) AS tpm_pc FROM rna_genes
       WHERE gene IN ('IFI27', 'IFI44L', 'IFIT1', 'ISG15', 'RSAD2', 'SIGLEC1'))
ON gene USING first(tpm_pc) ORDER BY provider, collection_date;
