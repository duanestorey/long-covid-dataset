-- 01 · Lab results basics
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/01_labs_basics.sql

-- What was measured, how often, over what period, and whether values are comparable across labs
SELECT analyte_id, test, n_results, first_date, last_date, assay_specific
FROM analytes ORDER BY n_results DESC, analyte_id LIMIT 20;

-- One marker over time, in one standard unit across every lab (CRP in mg/L)
SELECT date, value_std AS crp_mg_l, source FROM series WHERE analyte_id = 'crp' ORDER BY date, source, crp_mg_l;

-- Several markers side by side, one row per date
PIVOT (SELECT date, analyte_id, value_std FROM series
       WHERE analyte_id IN ('crp', 'lymphocytes_abs', 'neutrophils_abs', 'alt'))
ON analyte_id USING avg(value_std) ORDER BY date;

-- Assay-specific markers (cytokines, antibodies): compare within one lab and unit only
SELECT source, unit, count(*) AS n, min(date) AS first, max(date) AS last,
       min(value_num) AS min, max(value_num) AS max
FROM results WHERE analyte_id = 'il6' GROUP BY ALL ORDER BY first, source, unit;

-- Tests most often outside their reference range
SELECT analyte_id, count(*) AS out_of_range,
       (SELECT count(*) FROM results r2 WHERE r2.analyte_id = o.analyte_id) AS total
FROM out_of_range o GROUP BY 1 HAVING total >= 5 ORDER BY out_of_range DESC, analyte_id LIMIT 15;
