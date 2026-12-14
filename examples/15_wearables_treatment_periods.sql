-- 15 · Wearables across illness and treatment periods
-- Run from the repo root:  duckdb -readonly data/longcovid.duckdb < examples/15_wearables_treatment_periods.sql
--
-- Periods come from the timeline and treatment tables in PATIENT.md. Many things change at once (illness,
-- treatments, CPAP, devices), so differences are descriptive, not causal. Compare within one device.

WITH periods(period, d0, d1, device) AS (VALUES
  ('1 · before infection (Garmin)',            DATE '2023-01-01', DATE '2023-12-12', 'garmin_instinct2'),
  ('2 · acute phase (Garmin)',                 DATE '2023-12-13', DATE '2024-03-31', 'garmin_instinct2'),
  ('3 · 2024 Apr–Sep (Garmin)',                DATE '2024-04-01', DATE '2024-09-19', 'garmin_instinct2'),
  ('4 · before antiviral protocol (Ultra 2)',  DATE '2026-01-01', DATE '2026-03-30', 'apple_watch_ultra2'),
  ('5 · antiviral protocol (Ultra 2)',         DATE '2026-03-31', DATE '2026-06-16', 'apple_watch_ultra2'),
  ('6 · after protocol, to bisoprolol',        DATE '2026-06-17', DATE '2026-10-27', 'apple_watch_ultra2'),
  ('7 · bisoprolol (Ultra 2)',                 DATE '2026-10-28', DATE '2026-11-15', 'apple_watch_ultra2'))
SELECT p.period, count(DISTINCT w.date) AS n_days,
       round(avg(w.resting_hr), 1) AS resting_hr, round(avg(w.hrv_sdnn_mean), 1) AS hrv_sdnn_ms,
       round(avg(s.total_sleep_h), 2) AS sleep_h,
       -- stage hours only from staged nights (Garmin nights before 2023-09-12 have total sleep only)
       round(avg(s.deep_h) FILTER (WHERE s.asleep_unstaged_h = 0), 2) AS deep_h,
       round(avg(s.awake_h) FILTER (WHERE s.asleep_unstaged_h = 0), 2) AS awake_h,
       count(s.night) FILTER (WHERE s.asleep_unstaged_h = 0) AS staged_nights
FROM periods p
JOIN wearable_daily w ON w.device = p.device AND w.date BETWEEN p.d0 AND p.d1
LEFT JOIN wearable_sleep s ON s.night = w.date AND s.device = w.device
GROUP BY p.period ORDER BY p.period;

-- Weekly resting HR and HRV through the 2026 antiviral protocol, with CRP and IL-6 where drawn that week
SELECT date_trunc('week', w.date) AS week,
       round(avg(w.resting_hr), 1) AS resting_hr, round(avg(w.hrv_sdnn_mean), 1) AS hrv_sdnn_ms,
       round(avg(s.total_sleep_h), 2) AS sleep_h,
       (SELECT max(value_std) FROM results r WHERE r.analyte_id = 'crp' AND date_trunc('week', r.date) = date_trunc('week', w.date)) AS crp,
       (SELECT max(value_std) FROM results r WHERE r.analyte_id = 'il6' AND date_trunc('week', r.date) = date_trunc('week', w.date)) AS il6
FROM wearable_daily w
LEFT JOIN wearable_sleep s ON s.night = w.date AND s.device = w.device
WHERE w.device = 'apple_watch_ultra2' AND w.date BETWEEN DATE '2026-03-01' AND DATE '2026-07-31'
GROUP BY ALL ORDER BY week;
