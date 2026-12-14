-- 07 · Immune exhaustion: checkpoint receptors measured on cells (flow cytometry) vs their genes (RNA-seq)
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/07_immune_exhaustion.sql
--
-- Hypothesis: chronic antigen exposure in long COVID drives T and NK cells towards an "exhausted" state,
-- with inhibitory receptors (PD-1, TIGIT, LAG-3, CTLA-4, TIM-3) up-regulated. Teletest immune panels
-- measured these receptors on CD8 T cells, NK cells and Tregs; RNA-seq gives the matching genes.
-- n = 1 and few matched dates: hypothesis-generating only.

-- Checkpoint receptors on cells over time (% of each cell population positive)
PIVOT (SELECT date, analyte_id, value_num FROM results
       WHERE regexp_matches(analyte_id, '^(pd1|tigit|lag3|ctla4)_(cd8|nk|treg)_pct$'))
ON analyte_id USING first(value_num) ORDER BY date;

-- The same receptors' genes in each RNA sample (TPM), within provider
PIVOT (SELECT collection_date, provider, gene, round(tpm_pc, 2) AS tpm_pc FROM rna_genes
       WHERE gene IN ('PDCD1', 'TIGIT', 'LAG3', 'CTLA4', 'HAVCR2', 'TOX'))
ON gene USING first(tpm_pc) ORDER BY provider, collection_date;

-- Matched within ±3 days: % of CD8 T cells expressing each receptor (flow) next to the gene's TPM
WITH pairs AS (
  SELECT p.rna_date, p.provider, p.lab_date, p.days_apart,
         upper(split_part(p.analyte_id, '_', 1)) AS receptor, p.value_num AS pct_cd8_positive, p.sample
  FROM rna_lab_pairs p WHERE regexp_matches(p.analyte_id, '^(pd1|tigit|lag3|ctla4)_cd8_pct$'))
SELECT pairs.*, round(g.tpm_pc, 2) AS gene_tpm
FROM pairs
JOIN rna_genes g ON g.sample = pairs.sample
 AND g.gene = CASE receptor WHEN 'PD1' THEN 'PDCD1' ELSE receptor END
QUALIFY row_number() OVER (PARTITION BY pairs.sample, receptor ORDER BY abs(days_apart)) = 1
ORDER BY receptor, rna_date;

-- Exhaustion and clonal expansion together: TCR beta clonality per sample alongside PDCD1/TOX
WITH clon AS (
  SELECT sample, round(1 - (-sum(p * ln(p))) / ln(count(*)), 3) AS trb_clonality
  FROM (SELECT sample, count / sum(count) OVER (PARTITION BY sample) AS p FROM rna_clonotypes WHERE chain = 'TRB')
  GROUP BY sample)
SELECT g.collection_date, g.provider, c.trb_clonality,
       round(max(g.tpm_pc) FILTER (WHERE g.gene = 'PDCD1'), 2) AS PDCD1_tpm,
       round(max(g.tpm_pc) FILTER (WHERE g.gene = 'TOX'), 2) AS TOX_tpm
FROM rna_genes g JOIN clon c USING (sample)
WHERE g.gene IN ('PDCD1', 'TOX') GROUP BY ALL ORDER BY g.provider, g.collection_date;
