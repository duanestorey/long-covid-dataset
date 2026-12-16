-- 13 · Wearables basics: heart rate, HRV, sleep and ECGs from the patient's watches
-- Run from the repo root:  duckdb -readonly data/longcovid.duckdb < examples/13_wearables_basics.sql
--
-- Devices: garmin_instinct2 (2021-04 → 2024-09-20), apple_watch_ultra2 (→ 2026-12-04), apple_watch_ultra4.
-- Device changes shift the numbers (resting HR, sleep stages, HRV sampling): compare within one device.
-- Times are local wall-clock time. See wearables/README.md.

-- Coverage per device
SELECT device, min(date) AS first_day, max(date) AS last_day, count(*) AS n_days,
       count(resting_hr) AS days_with_resting_hr, count(hrv_sdnn_mean) AS days_with_hrv
FROM wearable_daily GROUP BY device ORDER BY first_day;

-- Monthly resting HR, HRV and sleep, per device
SELECT date_trunc('month', d.date) AS month, d.device,
       round(avg(d.resting_hr), 1) AS resting_hr, round(avg(d.hrv_sdnn_mean), 1) AS hrv_sdnn_ms,
       round(avg(s.total_sleep_h), 2) AS sleep_h, round(avg(s.deep_h), 2) AS deep_h, round(avg(s.rem_h), 2) AS rem_h
FROM wearable_daily d
LEFT JOIN wearable_sleep s ON s.night = d.date AND s.device = d.device
GROUP BY ALL ORDER BY month, d.device;

-- Garmin only, same device throughout: the year before the December 2023 infection vs the year after
SELECT CASE WHEN date < DATE '2023-12-13' THEN '1 · year before infection' ELSE '2 · year after infection' END AS period,
       round(avg(resting_hr), 1) AS resting_hr, round(avg(hr_mean), 1) AS mean_hr,
       count(*) AS n_days
FROM wearable_daily
WHERE device = 'garmin_instinct2' AND date BETWEEN DATE '2022-12-13' AND DATE '2024-09-19'
GROUP BY 1 ORDER BY 1;

-- Daily heart-rate profile (mean HR by local hour), Garmin 2022 vs Garmin 2024
SELECT hour,
       round(avg(hr_mean) FILTER (WHERE year(date) = 2022), 1) AS garmin_2022,
       round(avg(hr_mean) FILTER (WHERE year(date) = 2024), 1) AS garmin_2024
FROM wearable_hr_hourly WHERE device = 'garmin_instinct2'
GROUP BY hour ORDER BY hour;

-- One night as a hypnogram (stage segments in order)
SELECT start, "end", stage, minutes FROM wearable_sleep_stages
WHERE start >= (SELECT max(sleep_start) FROM wearable_sleep) ORDER BY start;

-- ECG recordings by month and Apple's classification; then one 30-second trace, ready to plot
SELECT date_trunc('month', ecg_id) AS month, classification, count(*) AS n, round(avg(avg_hr)) AS avg_hr
FROM wearable_ecg GROUP BY ALL ORDER BY month;

SELECT t_s, voltage_uv FROM wearable_ecg_samples
WHERE ecg_id = (SELECT max(ecg_id) FROM wearable_ecg) ORDER BY t_s LIMIT 1024;
