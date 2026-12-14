-- Wearable (watch) views, kept separate from the lab and RNA-seq views in views.sql.
-- Source files: wearables/ (see wearables/README.md). All times are local wall-clock time, no UTC offset.
-- Devices differ (garmin_instinct2, apple_watch_ultra2, apple_watch_ultra4): compare within one device.

-- One row per day per device: resting HR, HR summary, hours with HR data, HRV (SDNN) mean and count.
CREATE OR REPLACE VIEW wearable_daily AS
SELECT * FROM read_csv('wearables/daily.tsv', delim = '\t', header = true,
  columns = {'date': 'DATE', 'device': 'VARCHAR', 'resting_hr': 'DOUBLE', 'hr_mean': 'DOUBLE', 'hr_min': 'DOUBLE',
             'hr_max': 'DOUBLE', 'hours_with_hr': 'INTEGER', 'hrv_sdnn_mean': 'DOUBLE', 'hrv_n': 'INTEGER'});

-- One row per local hour per device.
CREATE OR REPLACE VIEW wearable_hr_hourly AS
SELECT * FROM read_csv('wearables/heart_rate_hourly.tsv.gz', delim = '\t', header = true,
  columns = {'date': 'DATE', 'hour': 'INTEGER', 'device': 'VARCHAR', 'hr_mean': 'DOUBLE', 'hr_min': 'DOUBLE',
             'hr_max': 'DOUBLE', 'n_samples': 'INTEGER'});

-- Every HRV (SDNN, ms) reading. Apple Watch only; the Garmin data has no HRV.
CREATE OR REPLACE VIEW wearable_hrv AS
SELECT * FROM read_csv('wearables/hrv.tsv.gz', delim = '\t', header = true,
  columns = {'local_time': 'TIMESTAMP', 'device': 'VARCHAR', 'hrv_sdnn_ms': 'DOUBLE'});

-- Each lab blood-draw date with the 7 days of watch data before it (inclusive).
CREATE OR REPLACE VIEW wearable_lab_days AS
SELECT d.date AS lab_date, w.device,
       round(avg(w.resting_hr), 1) AS resting_hr_7d, round(avg(w.hrv_sdnn_mean), 1) AS hrv_sdnn_7d,
       count(*) AS days_with_data
FROM (SELECT DISTINCT date FROM results) d
JOIN wearable_daily w ON w.date BETWEEN d.date - INTERVAL 6 DAY AND d.date
GROUP BY ALL;

-- Apple Watch ECG recordings (single lead, about 30 s at 512 Hz): one row per recording.
CREATE OR REPLACE VIEW wearable_ecg AS
SELECT * FROM read_csv('wearables/ecg_recordings.tsv', delim = '\t', header = true,
  columns = {'ecg_id': 'TIMESTAMP', 'device': 'VARCHAR', 'classification': 'VARCHAR', 'avg_hr': 'DOUBLE',
             'sampling_hz': 'DOUBLE', 'n_samples': 'INTEGER', 'duration_s': 'DOUBLE'});

-- ECG waveforms, one row per voltage sample: t_s = seconds from the start of the recording.
CREATE OR REPLACE VIEW wearable_ecg_samples AS
SELECT ecg_id::TIMESTAMP AS ecg_id, (i - 1) / sampling_hz AS t_s, voltage_uv[i] AS voltage_uv
FROM (SELECT *, generate_subscripts(voltage_uv, 1) AS i
      FROM read_json('wearables/ecg_waveforms.jsonl.gz', format = 'newline_delimited',
        columns = {'ecg_id': 'VARCHAR', 'sampling_hz': 'DOUBLE', 'voltage_uv': 'DOUBLE[]'}));

-- One row per night per device (night = the wake-up date). Hours by stage; asleep_unstaged_h is sleep without
-- stages (all Garmin nights before 2023-09-12). in_bed_h is Garmin only.
CREATE OR REPLACE VIEW wearable_sleep AS
SELECT * FROM read_csv('wearables/sleep_nightly.tsv', delim = '\t', header = true,
  columns = {'night': 'DATE', 'device': 'VARCHAR', 'sleep_start': 'TIMESTAMP', 'sleep_end': 'TIMESTAMP',
             'total_sleep_h': 'DOUBLE', 'core_h': 'DOUBLE', 'deep_h': 'DOUBLE', 'rem_h': 'DOUBLE',
             'asleep_unstaged_h': 'DOUBLE', 'awake_h': 'DOUBLE', 'in_bed_h': 'DOUBLE'});

-- Every sleep-stage segment (hypnogram): local start/end, stage, device, minutes.
CREATE OR REPLACE VIEW wearable_sleep_stages AS
SELECT * FROM read_csv('wearables/sleep_stages.tsv.gz', delim = '\t', header = true,
  columns = {'start': 'TIMESTAMP', 'end': 'TIMESTAMP', 'stage': 'VARCHAR', 'device': 'VARCHAR', 'minutes': 'DOUBLE'});

-- Activity per local day and per local hour: steps, active energy (kJ), Apple exercise minutes.
-- All sources merged and de-duplicated by Apple Health (watch, phone, Garmin Connect); exercise minutes from 2024-09 only.
CREATE OR REPLACE VIEW wearable_activity AS
SELECT * FROM read_csv('wearables/activity_daily.tsv', delim = '\t', header = true,
  columns = {'date': 'DATE', 'steps': 'INTEGER', 'active_energy_kj': 'DOUBLE', 'exercise_min': 'DOUBLE', 'hours_with_data': 'INTEGER'});
CREATE OR REPLACE VIEW wearable_activity_hourly AS
SELECT * FROM read_csv('wearables/activity_hourly.tsv.gz', delim = '\t', header = true,
  columns = {'date': 'DATE', 'hour': 'INTEGER', 'steps': 'INTEGER', 'active_energy_kj': 'DOUBLE', 'exercise_min': 'DOUBLE'});

-- Individual readings: respiratory rate (mostly during sleep), blood oxygen, and nightly wrist temperature (Apple, absolute °C).
CREATE OR REPLACE VIEW wearable_respiratory_rate AS
SELECT * FROM read_csv('wearables/respiratory_rate.tsv.gz', delim = '\t', header = true,
  columns = {'local_time': 'TIMESTAMP', 'device': 'VARCHAR', 'breaths_per_min': 'DOUBLE'});
CREATE OR REPLACE VIEW wearable_spo2 AS
SELECT * FROM read_csv('wearables/spo2.tsv.gz', delim = '\t', header = true,
  columns = {'local_time': 'TIMESTAMP', 'device': 'VARCHAR', 'spo2_pct': 'DOUBLE'});
CREATE OR REPLACE VIEW wearable_wrist_temp AS
SELECT * FROM read_csv('wearables/wrist_temperature.tsv', delim = '\t', header = true,
  columns = {'night': 'DATE', 'device': 'VARCHAR', 'wrist_temp_c': 'DOUBLE'});

-- One row per night per Apple Watch: sleep, respiratory rate, SpO2 and wrist temperature together.
-- Readings from 18:00 the evening before to 12:00 count towards the night (= wake-up date).
CREATE OR REPLACE VIEW wearable_nightly_vitals AS
WITH r AS (SELECT CAST(local_time + INTERVAL 6 HOUR AS DATE) AS night, device,
                  round(avg(breaths_per_min), 1) AS resp_rate_mean, count(*) AS resp_n
           FROM wearable_respiratory_rate WHERE hour(local_time) >= 18 OR hour(local_time) < 12 GROUP BY ALL),
     o AS (SELECT CAST(local_time + INTERVAL 6 HOUR AS DATE) AS night, device,
                  round(avg(spo2_pct), 1) AS spo2_mean, min(spo2_pct) AS spo2_min, count(*) AS spo2_n
           FROM wearable_spo2 WHERE device LIKE 'apple%' AND (hour(local_time) >= 18 OR hour(local_time) < 12) GROUP BY ALL)
SELECT s.night, s.device, s.total_sleep_h, s.deep_h, s.rem_h, s.awake_h,
       r.resp_rate_mean, r.resp_n, o.spo2_mean, o.spo2_min, o.spo2_n, t.wrist_temp_c
FROM wearable_sleep s
LEFT JOIN r USING (night, device) LEFT JOIN o USING (night, device) LEFT JOIN wearable_wrist_temp t USING (night, device)
WHERE s.device LIKE 'apple%';
