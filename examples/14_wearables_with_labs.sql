-- 14 · Wearables with lab results and RNA-seq: sleep, heart rate and HRV around each blood draw
-- Run from the repo root:  duckdb -readonly data/longcovid.duckdb < examples/14_wearables_with_labs.sql
--
-- Question: do inflammation markers and blood counts move with sleep, resting heart rate and HRV in the days
-- before a draw? n = 1 and few draws: hypothesis-generating only. Compare within one device.

-- Sleep the night before each blood draw, next to CRP, IL-6, white cells and lymphocytes from that draw
WITH draw AS (
  SELECT date,
         max(value_std) FILTER (WHERE analyte_id = 'crp')             AS crp_mg_l,
         max(value_std) FILTER (WHERE analyte_id = 'il6')             AS il6,
         max(value_std) FILTER (WHERE analyte_id = 'wbc')             AS wbc,
         max(value_std) FILTER (WHERE analyte_id = 'lymphocytes_abs') AS lymphocytes
  FROM results WHERE analyte_id IN ('crp', 'il6', 'wbc', 'lymphocytes_abs') GROUP BY date)
SELECT d.date, s.device, s.total_sleep_h, s.deep_h, s.rem_h, s.awake_h,
       d.crp_mg_l, d.il6, d.wbc, d.lymphocytes
FROM draw d JOIN wearable_sleep s ON s.night = d.date
ORDER BY d.date;

-- The 7 days before each draw (resting HR, HRV, sleep) alongside CRP
WITH week AS (
  SELECT l.lab_date, l.device, l.resting_hr_7d, l.hrv_sdnn_7d,
         (SELECT round(avg(total_sleep_h), 2) FROM wearable_sleep s
          WHERE s.device = l.device AND s.night BETWEEN l.lab_date - INTERVAL 6 DAY AND l.lab_date) AS sleep_7d
  FROM wearable_lab_days l)
SELECT w.*, r.value_std AS crp, r.std_unit, r.source
FROM week w JOIN results r ON r.date = w.lab_date AND r.analyte_id = 'crp'
ORDER BY w.lab_date;

-- Correlations within the Apple Watch Ultra 2 period: 7-day wearables vs CRP and lymphocytes
-- (few points; treat as a sketch)
WITH x AS (
  SELECT l.resting_hr_7d, l.hrv_sdnn_7d,
         (SELECT avg(total_sleep_h) FROM wearable_sleep s WHERE s.device = l.device
            AND s.night BETWEEN l.lab_date - INTERVAL 6 DAY AND l.lab_date) AS sleep_7d,
         max(r.value_std) FILTER (WHERE r.analyte_id = 'crp') AS crp,
         max(r.value_std) FILTER (WHERE r.analyte_id = 'lymphocytes_abs') AS lymphocytes
  FROM wearable_lab_days l JOIN results r ON r.date = l.lab_date
  WHERE l.device = 'apple_watch_ultra2' GROUP BY ALL)
SELECT count(crp) AS n_crp_draws, count(lymphocytes) AS n_lymphocyte_draws,
       round(corr(resting_hr_7d, crp), 2) AS r_resting_hr_crp,
       round(corr(hrv_sdnn_7d, crp), 2)   AS r_hrv_crp,
       round(corr(sleep_7d, crp), 2)      AS r_sleep_crp,
       round(corr(hrv_sdnn_7d, lymphocytes), 2) AS r_hrv_lymphocytes
FROM x;

-- RNA-seq samples with the week of watch data before each draw (sleep, resting HR, HRV)
SELECT r.sample, r.collection_date, w.device,
       round(avg(w.resting_hr), 1) AS resting_hr_7d, round(avg(w.hrv_sdnn_mean), 1) AS hrv_7d,
       round(avg(s.total_sleep_h), 2) AS sleep_7d, round(avg(s.deep_h), 2) AS deep_7d
FROM rna_samples r
JOIN wearable_daily w ON w.date BETWEEN r.collection_date - INTERVAL 6 DAY AND r.collection_date
LEFT JOIN wearable_sleep s ON s.night = w.date AND s.device = w.device
GROUP BY ALL ORDER BY r.collection_date;
