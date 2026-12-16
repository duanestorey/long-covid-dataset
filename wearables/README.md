# Wearables: heart rate, HRV, sleep, activity, breathing, blood oxygen, temperature and ECGs

Continuous heart-rate data from April 2021 to December 2026, covering the period before the December 2023 infection, the acute phase and the long COVID years. Sleep (duration and stages) covers 1,760 nights over the same period, and daily activity (steps, energy) covers 2,078 days from April 2021. Respiratory rate, blood oxygen (SpO2) and wrist temperature during sleep come from the Apple watches, from late 2024 and early 2025. HRV is available from September 2024, along with 209 single-lead ECG recordings with full waveforms.

## Devices

| `device` | Watch | Dates | Heart rate | Resting HR | HRV |
|---|---|---|---|---|---|
| `garmin_instinct2` | Garmin Instinct 2 (synced through Garmin Connect) | 2021-04-22 → 2024-09-20 | yes (about every 2 min) | yes | no |
| `apple_watch_ultra2` | Apple Watch Ultra 2 | 2024-09-20 → 2026-12-04 | yes | yes | yes (about 11 readings a day) |
| `apple_watch_ultra4` | Apple Watch Ultra 4 | 2026-12-04 → | yes | yes | yes (about 190 readings a day) |

**Device changes are visible in the data. Compare values within one device:**
- **Garmin → Apple (2024-09-20):** resting HR steps up from about 53 to the mid-60s. Garmin and Apple calculate resting HR differently, so most of this step comes from the change of device, not from the patient.
- **Ultra 2 → Ultra 4 (2026-12-04):** HRV readings become far more frequent: about 190 a day, compared with about 11. Daily HRV means from the Ultra 4 average many more readings, so their spread and level can differ from the Ultra 2.

## Files

| File | Rows | One row per |
|---|---|---|
| `daily.tsv` | 1,880 | day and device: `resting_hr`, `hr_mean`, `hr_min`, `hr_max`, `hours_with_hr`, `hrv_sdnn_mean`, `hrv_n` |
| `heart_rate_hourly.tsv.gz` | 42,628 | local hour and device: `hr_mean`, `hr_min`, `hr_max`, `n_samples` |
| `hrv.tsv.gz` | 10,939 | HRV reading: `local_time`, `device`, `hrv_sdnn_ms` |
| `sleep_nightly.tsv` | 1,760 | night and device: `sleep_start`, `sleep_end`, `total_sleep_h`, `core_h`, `deep_h`, `rem_h`, `asleep_unstaged_h`, `awake_h`, `in_bed_h` |
| `sleep_stages.tsv.gz` | 30,688 | sleep-stage segment: `start`, `end`, `stage`, `device`, `minutes` |
| `activity_daily.tsv` | 2,078 | day: `steps`, `active_energy_kj`, `exercise_min`, `hours_with_data` |
| `activity_hourly.tsv.gz` | 41,966 | local hour: `steps`, `active_energy_kj`, `exercise_min` |
| `respiratory_rate.tsv.gz` | 38,073 | reading: `local_time`, `device`, `breaths_per_min` |
| `spo2.tsv.gz` | 18,605 | reading: `local_time`, `device`, `spo2_pct` |
| `wrist_temperature.tsv` | 658 | night: `night`, `device`, `wrist_temp_c` |
| `ecg_recordings.tsv` | 209 | ECG recording: `ecg_id` (local start time), `device`, `classification`, `avg_hr`, `sampling_hz`, `n_samples`, `duration_s` |
| `ecg_waveforms.jsonl.gz` | 209 | ECG recording: `ecg_id`, `sampling_hz`, `voltage_uv` (the full trace in µV, one value per sample) |
| `MANIFEST.csv`, `SHA256SUMS` | | file sizes and checksums |

DuckDB views (in `data/longcovid.duckdb`, defined separately in `data/views_wearables.sql`):
- `wearable_daily`
- `wearable_hr_hourly`
- `wearable_hrv`
- `wearable_lab_days`: each lab blood-draw date with the average resting HR and HRV over the 7 days up to it
- `wearable_sleep`: one row per night
- `wearable_sleep_stages`: every sleep-stage segment (a hypnogram)
- `wearable_activity`, `wearable_activity_hourly`: steps, active energy and exercise minutes per day and per hour
- `wearable_respiratory_rate`, `wearable_spo2`, `wearable_wrist_temp`: individual readings
- `wearable_nightly_vitals`: one row per night (Apple watches) with sleep, mean respiratory rate, mean and lowest SpO2, and wrist temperature together
- `wearable_ecg`: one row per ECG recording
- `wearable_ecg_samples`: ECG waveforms, one row per sample (`ecg_id`, `t_s` seconds from the start, `voltage_uv`)

```sql
-- Monthly resting HR and HRV, per device
SELECT date_trunc('month', date) AS month, device,
       round(avg(resting_hr), 1) AS resting_hr, round(avg(hrv_sdnn_mean), 1) AS hrv_sdnn
FROM wearable_daily GROUP BY ALL ORDER BY month;
```

## Sleep

- **1,760 nights**, 2021-04-23 to 2026-12-14: 958 from the Garmin, 792 from the Ultra 2 and 10 from the Ultra 4.
- **`night` is the wake-up date.** Segments from 12:00 the day before to 12:00 count towards that night, so a daytime nap after noon counts towards the following night.
- **Stages:** `core` (light), `deep`, `rem` and `awake`. `total_sleep_h` = core + deep + REM + unstaged sleep.
- **Garmin nights before 2023-09-12 have no stages**, only total sleep (`asleep_unstaged_h`) and time in bed (`in_bed_h`). From then on, Garmin nights are staged too.
- **Garmin and Apple stage sleep very differently.** Apple reports far more REM and core sleep (on average 1.9 h REM, compared with 0.3 h on the Garmin), so compare stage hours within one device only.
- Sleep is the watch's own estimate, not a sleep study. CPAP started around 2024-09, close to the Garmin → Apple switch, so the two changes can't be told apart in the data. The 2025-03-03 sleep study is in [`records/`](../records/2025-03-03_Sleep-PSG_Overnight_IMED.md).
- Only the watches' sleep data is included; the phone's own "in bed" schedule entries are excluded.

## Activity

- **Steps and active energy from 2021-04-01**, with all sources merged: the phone, the Garmin (through Garmin Connect) and the Apple watches. Apple Health removes double counting between devices, so each day is counted once whichever device recorded it. There is no `device` column.
- **`exercise_min`** is Apple's exercise ring, so it is only available from 2024-09 and is 0 before.
- Active energy is in kJ (1 kcal = 4.184 kJ). Garmin and Apple estimate it differently.
- Daily steps fell sharply in 2024, the acute phase: an average of about 4,600 a day, compared with 7,700–9,300 in 2021–2023.

## Respiratory rate, blood oxygen and wrist temperature

- **Respiratory rate:** 38,073 readings from the Apple watches (2024-09 onwards), almost all during sleep.
- **SpO2:** 18,464 Apple Watch readings (2024-09 onwards), plus 141 readings from a separate overnight pulse oximeter (`pulse_oximeter`, 2025-03 to 2026-02). Only those 141 reached Apple Health; the oximeter's full overnight recordings are not included. Watch SpO2 readings are spot readings, mostly at night, and are less accurate than a medical oximeter.
- **Wrist temperature:** one value per night from 2025-02, in absolute °C. Apple's measure is designed for changes from your own baseline (deviation from the median), not as body temperature.
- The Garmin data has none of these.

## ECG recordings

- **209 recordings** from 2024-09-20 to 2026-12-14: 191 on the Ultra 2 and 18 on the Ultra 4. They were taken on demand rather than on a schedule, so they are not a random sample of the day.
- Apple's ECG app records **a single lead** (similar to lead I) for about 30 s at **512 Hz**, in microvolts. It is not a 12-lead clinical ECG.
- `classification` is Apple's own automated result: 206 "Sinus Rhythm" and 3 "Inconclusive Poor Recording". None were classified as atrial fibrillation. `avg_hr` is empty for the poor recordings.
- There are no ECGs in September and October 2025 or in March 2026.

```sql
-- One ECG trace, ready to plot (time in seconds, voltage in µV)
SELECT t_s, voltage_uv FROM wearable_ecg_samples
WHERE ecg_id = (SELECT max(ecg_id) FROM wearable_ecg) ORDER BY t_s;
```

## How to read it

- **Times are local wall-clock time, with no UTC offset.** The patient lived in Spain and in British Columbia, Canada, during this period. Each reading was moved into the local time zone of the day it was taken, so sleep and daily patterns line up across moves. Days with time-zone travel may be off by a few hours.
- **HRV is Apple's SDNN** from short (about 1-minute) readings, taken mostly at rest and during sleep. It is not comparable to the RMSSD values in the Holter reports.
- **`hours_with_hr`** shows how many hours of a day have heart-rate data. Low values mean the watch was off or charging, not a change in the patient.
- **`resting_hr`** is the watch's own daily estimate. The other HR columns are summarised from the raw samples.
- **Things that affect HR and HRV**, all in the timeline in [`PATIENT.md`](../PATIENT.md):
  - the December 2023 infection and the acute phase in 2024;
  - CPAP, from about 2024-09;
  - the 2026 antiviral protocol;
  - bisoprolol, from 2026-10-28 to about 2026-11-15;
  - other treatments and illness episodes.

## Source and processing

The data was exported from Apple Health on the patient's phone with Health Auto Export. Watch data is included, plus activity from the phone and the 141 oximeter SpO2 readings; the oximeter's heart-rate readings, other devices' ECG readings and other apps' entries are left out. The ECG waveforms are the full voltage traces as recorded, rounded to 0.01 µV. Hourly and daily values were summarised from the raw samples; the raw samples themselves are available on request.
