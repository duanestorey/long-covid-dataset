-- 16 · Activity, breathing, blood oxygen and wrist temperature alongside lab results
-- Run from the repo root:  duckdb -readonly data/longcovid.duckdb < examples/16_activity_vitals_with_labs.sql
--
-- Questions: did daily activity fall after the infection? Does exertion precede "crash" days (post-exertional
-- malaise)? Do nightly respiratory rate and wrist temperature rise when CRP or IL-6 is high?
-- n = 1 and many confounders: hypothesis-generating only.

-- Daily steps by year (all sources, de-duplicated by Apple Health)
SELECT year(date) AS year, round(avg(steps)) AS steps_per_day, round(median(steps)) AS median_steps,
       count(*) FILTER (WHERE steps < 2000) AS days_under_2000_steps, count(*) AS n_days
FROM wearable_activity GROUP BY 1 ORDER BY 1;

-- Possible crash pattern: big-activity days (top 10%) and the activity and resting HR over the next 3 days
WITH a AS (
  SELECT a.date, a.steps, w.resting_hr,
         avg(a.steps) OVER (ORDER BY a.date ROWS BETWEEN 1 FOLLOWING AND 3 FOLLOWING) AS steps_next3,
         avg(w.resting_hr) OVER (ORDER BY a.date ROWS BETWEEN 1 FOLLOWING AND 3 FOLLOWING) AS rhr_next3
  FROM wearable_activity a
  LEFT JOIN wearable_daily w ON w.date = a.date AND w.device = 'apple_watch_ultra2'
  WHERE a.date BETWEEN DATE '2024-09-21' AND DATE '2026-12-03')
SELECT CASE WHEN steps >= (SELECT quantile_cont(steps, 0.9) FROM a) THEN 'big day' ELSE 'other day' END AS day_type,
       count(*) AS n, round(avg(steps)) AS steps, round(avg(steps_next3)) AS steps_next_3_days,
       round(avg(resting_hr), 1) AS rhr, round(avg(rhr_next3), 1) AS rhr_next_3_days
FROM a GROUP BY 1;

-- Each blood draw with the night before: respiratory rate, SpO2, wrist temperature, plus CRP and IL-6
SELECT v.night AS draw_date, v.device, v.resp_rate_mean, v.spo2_mean, v.spo2_min, v.wrist_temp_c, v.total_sleep_h,
       max(r.value_std) FILTER (WHERE r.analyte_id = 'crp') AS crp,
       max(r.value_std) FILTER (WHERE r.analyte_id = 'il6') AS il6,
       max(r.value_std) FILTER (WHERE r.analyte_id = 'wbc') AS wbc
FROM wearable_nightly_vitals v JOIN results r ON r.date = v.night
WHERE r.analyte_id IN ('crp', 'il6', 'wbc')
GROUP BY ALL ORDER BY draw_date;

-- Wrist temperature relative to the patient's own median (a rough "fever" signal), with any CRP that week
WITH t AS (SELECT night, wrist_temp_c, wrist_temp_c - median(wrist_temp_c) OVER () AS delta_c
           FROM wearable_wrist_temp WHERE device = 'apple_watch_ultra2')
SELECT t.night, t.wrist_temp_c, round(t.delta_c, 2) AS delta_c,
       (SELECT max(value_std) FROM results r WHERE r.analyte_id = 'crp'
          AND r.date BETWEEN t.night - INTERVAL 3 DAY AND t.night + INTERVAL 3 DAY) AS crp_within_3d
FROM t WHERE t.delta_c >= 0.5 ORDER BY t.night;
