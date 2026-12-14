-- 03 · Cytokines: protein in serum (labs) vs mRNA in blood (RNA-seq), matched by date
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/03_cytokines_blood_vs_rna.sql
--
-- Serum cytokine levels and cytokine gene expression measure different things (circulating protein,
-- possibly from tissues, vs transcription in blood cells), so they need not agree: that is the point
-- of comparing them. Lab cytokines are assay-specific, so compare each one within one lab.
-- Example: serum IL-6 is high throughout 2026 while IL6 mRNA in circulating blood cells stays very low (≈1 TPM or less),
-- which is consistent with IL-6 being produced outside the blood (an observation, not a conclusion).

-- Map lab analyte -> gene symbol
CREATE OR REPLACE TEMP TABLE cytokine_genes AS
SELECT * FROM (VALUES ('il6','IL6'), ('il1b','IL1B'), ('tnf_alpha','TNF'), ('il10','IL10'),
                      ('ifn_gamma','IFNG'), ('ifn_alpha','IFNA1'), ('il8','CXCL8'), ('il2','IL2'),
                      ('il4','IL4'), ('il17a','IL17A'), ('il12p70','IL12A'))
       AS t(analyte_id, gene);

-- Each RNA sample with the nearest serum cytokine result (±3 days) and that gene's expression
SELECT p.rna_date, p.provider, c.gene,
       p.lab_date, p.value AS serum_value, p.unit AS serum_unit, p.source AS lab,
       round(g.tpm_pc, 2) AS rna_tpm
FROM rna_lab_pairs p
JOIN cytokine_genes c USING (analyte_id)
JOIN rna_genes g ON g.sample = p.sample AND g.gene = c.gene
QUALIFY row_number() OVER (PARTITION BY p.sample, c.gene ORDER BY abs(p.days_apart)) = 1
ORDER BY c.gene, p.rna_date;

-- Does the RNA inflammatory signal track serum IL-6? Hallmark IL-6/JAK/STAT3 score vs nearest serum IL-6
-- ssGSEA scores are raw (unnormalized) enrichment scores in the thousands; compare them within a provider.
SELECT p.rna_date, p.provider, round(h.enrichment_score) AS il6_jak_stat3_score,
       p.value AS serum_il6, p.unit, p.source AS lab, p.days_apart
FROM rna_lab_pairs p
JOIN rna_hallmark h ON h.sample = p.sample AND h.pathway = 'HALLMARK_IL6_JAK_STAT3_SIGNALING'
WHERE p.analyte_id = 'il6'
QUALIFY row_number() OVER (PARTITION BY p.sample ORDER BY abs(p.days_apart)) = 1
ORDER BY p.rna_date;
