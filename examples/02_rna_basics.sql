-- 02 · RNA-seq basics
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/02_rna_basics.sql
-- Providers differ in specimen and library prep (Amatica/Novogene: whole blood, ribo-depleted;
-- Plasmidsaurus: PBMC, poly-A). Compare samples WITHIN a provider.

-- The samples, with sequencing QC
SELECT collection_date, provider, specimen, raw_reads, star_uniquely_mapped_pct, duplication_rate
FROM rna_samples ORDER BY collection_date;

-- One gene over time, per provider (IFI27: a strongly interferon-induced gene)
SELECT collection_date, provider, round(tpm_pc, 1) AS tpm_pc
FROM rna_genes
WHERE gene = 'IFI27' ORDER BY provider, collection_date;

-- A panel of interferon-stimulated genes as a pivot (rows = samples, columns = genes)
PIVOT (SELECT collection_date, provider, gene, round(tpm_pc, 1) AS tpm_pc
       FROM rna_genes
       WHERE gene IN ('IFI27', 'IFI44L', 'ISG15', 'MX1', 'RSAD2', 'SIGLEC1'))
ON gene USING first(tpm_pc) ORDER BY provider, collection_date;

-- Fair comparison across providers: each gene's rank within its own sample (1 = most expressed)
SELECT collection_date, provider, gene, tpm_rank
FROM (SELECT *, rank() OVER (PARTITION BY sample ORDER BY tpm_pc DESC) AS tpm_rank
      FROM rna_genes)
WHERE gene IN ('IL1B', 'S100A8', 'CD3E')
ORDER BY gene, collection_date;

-- Mitochondrial vs nuclear OXPHOS expression over time
SELECT collection_date, provider, round(mitonuclear_ratio, 3) AS mitonuclear_ratio
FROM rna_mito JOIN rna_samples USING (sample, collection_date) ORDER BY provider, collection_date;
