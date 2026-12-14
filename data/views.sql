-- Convenience views over the released data. Paths are relative to the repository root,
-- so run DuckDB from the repo root:
--
--   duckdb data/longcovid.duckdb < data/views.sql      (builds a small local database of views)
--   duckdb data/longcovid.duckdb                         (then query: SELECT * FROM il6;)
--
-- Every view reads the JSONL files directly, so it always reflects the current checkout.

-- Every result, one row each (see data/DICTIONARY.md for columns)
CREATE OR REPLACE VIEW results_all AS
SELECT * FROM read_json_auto('data/results.jsonl', format = 'newline_delimited');

-- Results without lab re-prints of earlier values or results marked invalid: use this for counting and trends
CREATE OR REPLACE VIEW results AS
SELECT * FROM results_all WHERE NOT reprint AND NOT invalid;

-- One row per source document, with nested results and translated sections
CREATE OR REPLACE VIEW records AS
SELECT * FROM read_json_auto('data/records.jsonl', format = 'newline_delimited', maximum_object_size = 33554432);

-- Catalogue of analytes: what was measured, how often, when, and whether values are comparable across labs
CREATE OR REPLACE VIEW analytes AS
SELECT analyte_id,
       mode(test)                     AS test,
       any_value(std_unit)            AS std_unit,
       bool_or(assay_specific)        AS assay_specific,
       count(*)                       AS n_results,
       min(date)                      AS first_date,
       max(date)                      AS last_date,
       string_agg(DISTINCT source, ', ') AS labs
FROM results
GROUP BY analyte_id;

-- Time series in standard units, for comparable (non-assay-specific) analytes
-- (one row per date, lab and value: the same result appearing in two documents counts once)
CREATE OR REPLACE VIEW series AS
SELECT DISTINCT ON (date, analyte_id, source, round(value_std, 2))
       date, analyte_id, test, value_std, std_unit, value, unit, derived_flag, flag, source, record_id
FROM results
WHERE value_std IS NOT NULL AND NOT coalesce(assay_specific, false)
ORDER BY date, analyte_id, source, round(value_std, 2);

-- Results outside their applicable reference range (our derived flag)
CREATE OR REPLACE VIEW out_of_range AS
SELECT date, analyte_id, test, value, unit, reference_range, derived_flag, flag, source, record_id
FROM results
WHERE derived_flag IN ('H', 'L', 'above_target', 'below_target');

-- Shortcuts for frequently asked markers
CREATE OR REPLACE VIEW il6 AS
SELECT date, value, unit, reference_range, flag, source, record_id FROM results WHERE analyte_id = 'il6' ORDER BY date;
CREATE OR REPLACE VIEW crp AS
SELECT date, value, unit, value_std, std_unit, flag, source, record_id FROM results WHERE analyte_id = 'crp' ORDER BY date;
CREATE OR REPLACE VIEW covid_antibodies AS
SELECT date, test, value, unit, reference_range, source, record_id
FROM results WHERE analyte_id LIKE 'sars_cov2%' ORDER BY analyte_id, source, date;

-- =====================================================================================
-- RNA-seq (omics/rna-seq/<date>_<provider>_<specimen>/). Every file carries `sample` and
-- `collection_date`, so each view below reads all samples at once with a glob.
-- Compare samples WITHIN a provider: providers differ in specimen (whole blood vs PBMC) and
-- library prep (ribo-depleted vs poly-A). See omics/rna-seq/README.md.
-- =====================================================================================

-- One row per RNA sample with sequencing QC
CREATE OR REPLACE VIEW rna_samples AS
SELECT sample, collection_date,
       CASE series WHEN 'amatica' THEN 'Amatica Health' WHEN 'novogene' THEN 'Novogene'
                   WHEN 'plasmidsaurus' THEN 'Plasmidsaurus' ELSE series END AS provider, specimen, library_layout, raw_reads, q30_rate,
       duplication_rate, star_uniquely_mapped_pct, salmon_mapping_pct
FROM read_json_auto('omics/rna-seq/*/qc/qc.json', union_by_name = true);

-- Gene-level expression, all samples. Use `tpm_pc` (TPM renormalised over protein-coding genes);
-- raw `tpm` in whole blood is inflated by short non-coding RNAs and can shift ~2x between samples.
CREATE OR REPLACE VIEW rna_genes AS
SELECT * FROM read_json_auto('omics/rna-seq/*/expression/genes.jsonl.gz', union_by_name = true);

-- TCR/BCR clonotypes (TRUST4)
CREATE OR REPLACE VIEW rna_clonotypes AS
SELECT * FROM read_json_auto('omics/rna-seq/*/trust4/clonotypes.jsonl', union_by_name = true);

-- Immune cell-type estimates: quanTIseq for every sample, plus ABIS for PBMC samples.
-- `pct` is the estimate as a percentage. Rough composition only: see examples/05 for how far these are from measured counts.
CREATE OR REPLACE VIEW rna_cell_types AS
SELECT sample, collection_date, method, method_version, cell_type,
       CASE WHEN unit = 'fraction' THEN value * 100 ELSE greatest(value, 0) END AS pct, value, unit
FROM read_json_auto('omics/rna-seq/*/deconvolution/*.jsonl', union_by_name = true);

-- Single-sample pathway scores: Hallmark ssGSEA, PROGENy signalling, transcription-factor activity
CREATE OR REPLACE VIEW rna_hallmark AS
SELECT * FROM read_json_auto('omics/rna-seq/*/pathways/ssgsea_hallmark.jsonl', union_by_name = true);
CREATE OR REPLACE VIEW rna_progeny AS
SELECT * FROM read_json_auto('omics/rna-seq/*/pathway_activity/progeny_scores.jsonl', union_by_name = true);
CREATE OR REPLACE VIEW rna_tf AS
SELECT * FROM read_json_auto('omics/rna-seq/*/tf_activity/tf_scores.jsonl.gz', union_by_name = true);

-- Mitochondrial vs nuclear OXPHOS expression
CREATE OR REPLACE VIEW rna_mito AS
SELECT * FROM read_json_auto('omics/rna-seq/*/mito_transcriptome/mitonuclear_ratio.jsonl', union_by_name = true);

-- Each RNA sample paired with every lab result drawn within 3 days of it
CREATE OR REPLACE VIEW rna_lab_pairs AS
SELECT s.sample, s.provider, s.collection_date AS rna_date, r.date AS lab_date,
       date_diff('day', s.collection_date, r.date) AS days_apart,
       r.analyte_id, r.test, r.value, r.value_num, r.unit, r.value_std, r.std_unit, r.flag, r.source, r.record_id
FROM rna_samples s
JOIN results r ON abs(date_diff('day', s.collection_date, r.date)) <= 3;

-- Transposable elements, including endogenous retroviruses (HERVs), per element and per family
CREATE OR REPLACE VIEW rna_te AS
SELECT * FROM read_json_auto('omics/rna-seq/*/te_expression/te_counts.jsonl.gz', union_by_name = true);
CREATE OR REPLACE VIEW rna_te_families AS
SELECT * FROM read_json_auto('omics/rna-seq/*/te_expression/family_counts.jsonl', union_by_name = true);

-- Interferon-stimulated gene (ISG) score: mean log2(tpm_pc+1) of six ISGs commonly used as a type I interferon signature
CREATE OR REPLACE VIEW rna_isg_score AS
SELECT sample, collection_date, provider, round(avg(ln(tpm_pc + 1) / ln(2)), 3) AS isg_score
FROM rna_genes WHERE gene IN ('IFI27', 'IFI44L', 'IFIT1', 'ISG15', 'RSAD2', 'SIGLEC1')
GROUP BY ALL;
