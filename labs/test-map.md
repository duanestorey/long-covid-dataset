# Test map

How each test name used in `records/` maps to a canonical analyte, standard unit and conversion factor. Assay-specific tests are never converted across labs.

| Test name in records | analyte_id | Category | Standard unit | Unit factors | Assay-specific | LOINC | Note |
|---|---|---|---|---|---|---|---|
| Anti-beta-2 glycoprotein I antibodies (IgA) | `ab2gpi_iga` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-beta-2 glycoprotein I antibodies IgA | `ab2gpi_iga` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-beta-2 glycoprotein I antibodies IgG | `ab2gpi_igg` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-beta-2 glycoprotein I antibodies IgM | `ab2gpi_igm` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anticardiolipin antibodies (IgA) | `acl_iga` | autoimmunity |  |  | yes |  | APL units are assay-specific; 'ALP-U/mL' is a misprint of APL-U/mL. Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): ALP-U/mL. |
| Anticardiolipin antibodies IgA | `acl_iga` | autoimmunity |  |  | yes |  | APL units are assay-specific; 'ALP-U/mL' is a misprint of APL-U/mL. Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): APL-U/mL. |
| Anticardiolipin antibodies (IgG) | `acl_igg` | autoimmunity |  |  | yes |  | GPL units are assay-specific; 'GLP-U/mL' is a misprint of GPL-U/mL. Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): GLP-U/mL. |
| Anticardiolipin antibodies IgG | `acl_igg` | autoimmunity |  |  | yes |  | GPL units are assay-specific; 'GLP-U/mL' is a misprint of GPL-U/mL. Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): GPL-U/mL. |
| Anticardiolipin antibodies IgM | `acl_igm` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): MPL-U/mL. |
| AMPA receptor 1 (GluR1) antibodies IgG | `ampar1_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| AMPA receptor 2 (GluR2) antibodies IgG | `ampar2_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-AMPA receptor antibodies | `ampar_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| Antinuclear antibodies (ANA) | `ana` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): titre. |
| Antinuclear antibodies (ANA), titre | `ana` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). |
| Anti-neutrophil cytoplasmic antibodies (ANCA) | `anca` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): titre. |
| Anti-amphiphysin antibodies | `anti_amphiphysin` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-cyclic citrullinated peptide antibodies (anti-CCP) | `anti_ccp` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-centromere antibodies (CENP-B) | `anti_cenpb` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-CV2 antibodies | `anti_cv2` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-dsDNA antibodies | `anti_dsdna` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-Hu (ANNA-1) antibodies | `anti_hu` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-Hu antibodies | `anti_hu` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-Jo-1 antibodies | `anti_jo1` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): IA, U/mL. |
| Anti-Ma2/Ta (PNMA2) antibodies | `anti_ma2` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-recoverin antibodies | `anti_recoverin` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-Ri antibodies | `anti_ri` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-RNP antibodies | `anti_rnp` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): IA. |
| Anti-RNP70 antibodies | `anti_rnp70` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-Scl-70 antibodies | `anti_scl70` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): IA. |
| Anti-Sm (Smith) antibodies | `anti_sm` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-SOX1 antibodies | `anti_sox1` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-SS-A/Ro antibodies | `anti_ssa` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-SS-B/La antibodies | `anti_ssb` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): U/mL. |
| Anti-titin antibodies | `anti_titin` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-Tr (DNER) antibodies | `anti_tr` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-Yo antibodies | `anti_yo` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-Zic4 antibodies | `anti_zic4` | autoimmunity |  |  |  |  | Qualitative result. |
| CASPR2 antibodies IgG | `caspr2_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-DPPX antibodies | `dppx_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-GABA-B receptor antibodies | `gababr_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| Glutamic acid decarboxylase 65 (GAD65) antibodies, IgG | `gad65_ab` | autoimmunity |  |  | yes |  | Autoantibody immunoassays are not harmonised (U/mL, IA, titre are assay-specific). Units kept as printed (assay-specific, not converted): IU/mL. |
| HLA-B27 | `hla_b27` | autoimmunity |  |  |  |  | Qualitative result. |
| LGI1 antibodies IgG | `lgi1_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-NMDA receptor antibodies | `nmdar_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| Anti-NMDA receptor antibodies (NR1) | `nmdar_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| Paraneoplastic antibody profile | `paraneoplastic_profile` | autoimmunity |  |  |  |  | Qualitative result. |
| Rheumatoid factor | `rheumatoid_factor` | autoimmunity | IU/mL | IU/mL×1 |  |  |  |
| VGKC complex antibodies (LGI1, CASPR2) | `vgkc_ab` | autoimmunity |  |  |  |  | Qualitative result. |
| Coronary artery calcium score (Agatston) | `cac_agatston` | cardiac |  |  |  |  | Cardiac CT calcium score. |
| Creatine kinase | `ck` | cardiac | U/L | U/L×1 |  | 2157-6 |  |
| Creatine kinase (CK) | `ck` | cardiac | U/L | U/L×1; IU/L×1 |  | 2157-6 |  |
| Creatine kinase (CK), total | `ck` | cardiac | U/L | IU/L×1 |  | 2157-6 |  |
| CK-MB | `ck_mb` | cardiac | µg/L | ng/mL×1 |  |  |  |
| Creatine kinase MB (CK-MB) | `ck_mb` | cardiac | µg/L | ng/mL×1 |  |  |  |
| PR interval | `ecg_pr_interval` | cardiac | ms | ms×1 |  |  | Resting 12-lead ECG measurement. |
| P-R-T axes | `ecg_prt_axes` | cardiac |  |  |  |  | Three axes printed as text. |
| QRS duration | `ecg_qrs_duration` | cardiac | ms | ms×1 |  |  | Resting 12-lead ECG measurement. |
| QT/QTc interval | `ecg_qt_qtc` | cardiac |  |  |  |  | Printed as 'QT/QTc' text (e.g. 342/425 ms). Units kept as printed (qualitative, not converted): ms. |
| Ventricular rate | `ecg_ventricular_rate` | cardiac | bpm | bpm×1 |  |  | Resting 12-lead ECG measurement. |
| Diastolic function (mitral filling pattern) | `echo_diastolic_function` | cardiac |  |  |  |  |  |
| Interventricular septum thickness | `echo_interventricular_septum_thickness` | cardiac | mm | mm×1 |  |  | Echocardiography measurement. |
| Left atrial diameter | `echo_left_atrial_diameter` | cardiac | mm | mm×1 |  |  | Echocardiography measurement. |
| Left ventricular ejection fraction (LVEF) | `echo_left_ventricular_ejection_fraction_lvef` | cardiac | % | %×1 |  |  | Echocardiography measurement. |
| Left ventricular end-diastolic diameter (LVEDD) | `echo_left_ventricular_end_diastolic_diameter_lvedd` | cardiac | mm | mm×1 |  |  | Echocardiography measurement. |
| Mitral E/A ratio | `echo_mitral_e_a_ratio` | cardiac | ratio | ∅×1 |  |  | Echocardiography measurement (dimensionless ratio). |
| Posterior wall thickness | `echo_posterior_wall_thickness` | cardiac | mm | mm×1 |  |  | Echocardiography measurement. |
| Pulmonary acceleration time | `echo_pulmonary_acceleration_time` | cardiac | ms | ms×1 |  |  | Echocardiography measurement. |
| TAPSE | `echo_tapse` | cardiac | mm | mm×1 |  |  | Echocardiography measurement. |
| Atrial fibrillation beats | `holter_af_beats` | cardiac | count | ∅×1 |  |  |  |
| Arrhythmias (R-R delay >140%) | `holter_arrhythmias_r_r_delay_140` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Artefact proportion | `holter_artefact_proportion` | cardiac | % | %×1 |  |  | 24-h Holter ECG summary value. |
| ASDNN (5-minute) | `holter_asdnn_5min` | cardiac | ms | ms×1 |  |  |  |
| Atrial couplets | `holter_atrial_couplets` | cardiac | count | ∅×1 |  |  |  |
| Atrial fibrillation duration | `holter_atrial_fibrillation_duration` | cardiac | min | min×1 |  |  | 24-h Holter ECG summary value. |
| Atrial runs | `holter_atrial_runs` | cardiac | count | ∅×1 |  |  |  |
| Beats analysed | `holter_beats_analysed` | cardiac | % | %×1 |  |  |  |
| Bradycardia (<60/min), total duration | `holter_bradycardia_duration` | cardiac |  |  |  |  |  |
| Bradycardia episodes (<50/min) | `holter_bradycardia_episodes_50_min` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Bradycardia episodes (<60/min) | `holter_bradycardia_episodes_60` | cardiac | count | ∅×1 |  |  |  |
| Heart rate, maximum | `holter_heart_rate_maximum` | cardiac | /min | /min×1 |  |  | Philips Holter definition (not the 1-minute average used by the 2024 device). |
| Heart rate, maximum (1-minute average) | `holter_heart_rate_maximum_1_minute_average` | cardiac | /min | /min×1 |  |  | 24-h Holter ECG summary value. |
| Heart rate, maximum (short interval) | `holter_heart_rate_maximum_short_interval` | cardiac | /min | /min×1 |  |  | 24-h Holter ECG summary value. |
| Heart rate, mean | `holter_heart_rate_mean` | cardiac | /min | /min×1 |  |  | 24-h Holter ECG summary value. |
| Heart rate, minimum | `holter_heart_rate_minimum` | cardiac | /min | /min×1 |  |  | Philips Holter definition (not the 1-minute average used by the 2024 device). |
| Heart rate, minimum (1-minute average) | `holter_heart_rate_minimum_1_minute_average` | cardiac | /min | /min×1 |  |  | 24-h Holter ECG summary value. |
| Heart rate, minimum (short interval) | `holter_heart_rate_minimum_short_interval` | cardiac | /min | /min×1 |  |  | 24-h Holter ECG summary value. |
| Interference (noise) episodes | `holter_interference_noise_episodes` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Isolated atrial premature complexes | `holter_isolated_apc` | cardiac | count | ∅×1 |  |  |  |
| Longest R-R interval | `holter_longest_rr` | cardiac | s | s×1 |  |  |  |
| Non-premature ventricular (escape) beats | `holter_non_premature_ventricular_escape_beats` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Pauses (R-R >2.00 s) | `holter_pauses_r_r_2_00_s` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| QRS complexes (total beats) | `holter_qrs_complexes_total_beats` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| R-on-T events | `holter_r_on_t_events` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Recording duration | `holter_recording_duration` | cardiac |  |  |  |  |  |
| RMSSD | `holter_rmssd` | cardiac | ms | ms×1 |  |  |  |
| SDANN (5-minute) | `holter_sdann_5min` | cardiac | ms | ms×1 |  |  |  |
| SDNN | `holter_sdnn` | cardiac | ms | ms×1 |  |  |  |
| Supraventricular ectopic beats, total | `holter_supraventricular_ectopic_beats_total` | cardiac | count | ∅×1 |  |  |  |
| Supraventricular premature beats (prematurity <80%) | `holter_supraventricular_premature_beats_prematurity_80` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Supraventricular tachycardia episodes (>120/min) | `holter_supraventricular_tachycardia_episodes_120_min` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Tachycardia (>100/min), total duration | `holter_tachycardia_duration` | cardiac |  |  |  |  |  |
| Tachycardia episodes (>100/min) | `holter_tachycardia_episodes_100` | cardiac | count | ∅×1 |  |  |  |
| Ventricular bigeminy episodes | `holter_ventricular_bigeminy_episodes` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Ventricular couplets | `holter_ventricular_couplets` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Ventricular ectopic beats, total | `holter_ventricular_ectopic_beats_total` | cardiac | count | ∅×1 |  |  |  |
| Ventricular ectopic + escape beats, total | `holter_ventricular_ectopic_escape_beats_total` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Ventricular premature beats (prematurity <90%) | `holter_ventricular_premature_beats_prematurity_90` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Ventricular runs (salvos) | `holter_ventricular_runs_salvos` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Ventricular tachycardia episodes (>4 beats) | `holter_ventricular_tachycardia_episodes_4_beats` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Ventricular triplets | `holter_ventricular_triplets` | cardiac | count | ∅×1 |  |  | 24-h Holter ECG summary value. Count (no unit printed). |
| Exercise test: arrhythmia counts (device) | `stress_arrhythmia_counts` | cardiac |  |  |  |  | Treadmill exercise ECG (stress test) summary value. Automated device counts, not a clinical reading. |
| Exercise test: maximum blood pressure | `stress_bp_max` | cardiac |  |  |  |  | Treadmill exercise ECG (stress test) summary value. Systolic/diastolic, mmHg. |
| Exercise test: resting blood pressure | `stress_bp_rest` | cardiac |  |  |  |  | Treadmill exercise ECG (stress test) summary value. Systolic/diastolic, mmHg. |
| Exercise test: exercise time (Bruce protocol) | `stress_exercise_time` | cardiac |  |  |  |  | Treadmill exercise ECG (stress test) summary value. Printed as min:s. |
| Exercise test: maximum heart rate | `stress_hr_max` | cardiac | bpm | bpm×1 |  |  | Treadmill exercise ECG (stress test) summary value. |
| Exercise test: maximum heart rate (% of predicted) | `stress_hr_max_pct_predicted` | cardiac | % | %×1 |  |  | Treadmill exercise ECG (stress test) summary value. |
| Exercise test: resting heart rate | `stress_hr_rest` | cardiac | bpm | bpm×1 |  |  | Treadmill exercise ECG (stress test) summary value. |
| Exercise test: maximum workload | `stress_mets_max` | cardiac | METs | METs×1 |  |  | Treadmill exercise ECG (stress test) summary value. |
| Exercise test: maximum rate-pressure product | `stress_rpp_max` | cardiac | mmHg·bpm | mmHg·bpm×1 |  |  | Treadmill exercise ECG (stress test) summary value. |
| Exercise test: ST/HR index | `stress_st_hr_index` | cardiac | µV/bpm | µV/bpm×1 |  |  | Treadmill exercise ECG (stress test) summary value. |
| Exercise test: maximum ST change | `stress_st_max_change` | cardiac | mV | mV×1 |  |  | Treadmill exercise ECG (stress test) summary value. |
| Troponin (high sensitivity) | `troponin_hs` | cardiac |  |  | yes |  | Vithas did not state troponin I vs T; hs-troponin assays are not interchangeable. The lab prints each result twice (ng/L and µg/L). Units kept as printed (assay-specific, not converted): ng/L, µg/L. |
| Troponin I (high sensitivity) | `troponin_i_hs` | cardiac |  |  | yes |  | hs-troponin I assays are not standardised between manufacturers (ng/L = pg/mL within an assay). Units kept as printed (assay-specific, not converted): ng/L, pg/mL. |
| Troponin T (high sensitivity) | `troponin_t_hs` | cardiac | ng/L | ng/L×1 |  |  |  |
| Antibody-synthesising lymphocytes (absolute) | `as_lymp_abs` | cbc | 10^9/L |  |  |  | Unit printed as 'cells/L' (komórek/l), which is implausible for values of 0.00-0.03 (Sysmex reports 10^9/L); 'cells/L' rows are not converted. |
| Antibody-synthesizing lymphocytes (absolute) | `as_lymp_abs` | cbc | 10^9/L |  |  |  | Unit printed as 'cells/L' (komórek/l), which is implausible for values of 0.00-0.03 (Sysmex reports 10^9/L); 'cells/L' rows are not converted. |
| Antibody-synthesising lymphocytes (%) | `as_lymp_pct` | cbc | % | %×1 |  |  |  |
| Antibody-synthesizing lymphocytes (%) | `as_lymp_pct` | cbc | % | %×1 |  |  |  |
| Basophils (absolute) | `basophils_abs` | cbc | 10^9/L | 10^3/µL×1; /µL×0.001; 10^9/L×1; /mm³×0.001; 10^3/mm³×1; G/L×1 |  | 26444-0 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Basophils (absolute, flow panel) | `basophils_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26444-0 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Basophils (flow cytometry) (absolute) | `basophils_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26444-0 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Basophils (%) | `basophils_pct` | cbc | % | %×1; % of leukocytes×1 |  | 26446-5 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Basophils (%, flow panel) | `basophils_pct` | cbc | % | %×1 |  | 26446-5 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Basophils (flow cytometry) (%) | `basophils_pct` | cbc | % | % of leukocytes×1 |  | 26446-5 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Differential comment | `differential_comment` | cbc |  |  |  |  |  |
| Eosinophils (absolute) | `eosinophils_abs` | cbc | 10^9/L | 10^3/µL×1; /µL×0.001; 10^9/L×1; /mm³×0.001; 10^3/mm³×1; G/L×1 |  | 26449-9 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Eosinophils (absolute, flow panel) | `eosinophils_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26449-9 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Eosinophils (flow cytometry) (absolute) | `eosinophils_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26449-9 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Eosinophils (%) | `eosinophils_pct` | cbc | % | %×1; % of leukocytes×1 |  | 26450-7 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Eosinophils (%, flow panel) | `eosinophils_pct` | cbc | % | %×1 |  | 26450-7 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Eosinophils (flow cytometry) (%) | `eosinophils_pct` | cbc | % | % of leukocytes×1 |  | 26450-7 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Haematocrit | `hematocrit` | cbc | % | %×1; L/L×100; ∅×100 |  | 4544-3 | L/L (and unitless fractions such as 0.45) multiplied by 100 to give %. |
| Hematocrit | `hematocrit` | cbc | % | %×1; L/L×100; ∅×100 |  | 4544-3 | L/L (and unitless fractions such as 0.45) multiplied by 100 to give %. |
| Haemoglobin | `hemoglobin` | cbc | g/L | g/dL×10; g/L×1 |  | 718-7 | Includes haemoglobin measured by blood-gas co-oximetry (venous whole blood). |
| Haemoglobin (oximetry) | `hemoglobin` | cbc | g/L | g/L×1 |  | 718-7 | Includes haemoglobin measured by blood-gas co-oximetry (venous whole blood). |
| Hemoglobin | `hemoglobin` | cbc | g/L | g/dL×10; g/L×1 |  | 718-7 | Includes haemoglobin measured by blood-gas co-oximetry (venous whole blood). |
| Hemoglobin (blood gas) | `hemoglobin` | cbc | g/L | g/L×1 |  | 718-7 | Includes haemoglobin measured by blood-gas co-oximetry (venous whole blood). |
| Immature granulocytes (absolute) | `ig_abs` | cbc | 10^9/L | 10^3/µL×1; 10^9/L×1 |  |  |  |
| Immature granulocytes (%) | `ig_pct` | cbc | % | %×1 |  |  |  |
| Lymphocytes (absolute) | `lymphocytes_abs` | cbc | 10^9/L | 10^3/µL×1; /µL×0.001; 10^9/L×1; /mm³×0.001; 10^3/mm³×1; x10³/mm³×1 |  | 26474-7 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Lymphocytes (absolute, flow panel) | `lymphocytes_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26474-7 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Lymphocytes (flow cytometry) (absolute) | `lymphocytes_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26474-7 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Lymphocytes (%) | `lymphocytes_pct` | cbc | % | %×1; % of leukocytes×1 |  | 26478-8 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Lymphocytes (%, flow panel) | `lymphocytes_pct` | cbc | % | % of leukocytes×1 |  | 26478-8 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Lymphocytes (flow cytometry) (%) | `lymphocytes_pct` | cbc | % | % of leukocytes×1 |  | 26478-8 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Mean corpuscular haemoglobin (MCH) | `mch` | cbc | pg | pg×1 |  | 785-6 |  |
| Mean corpuscular hemoglobin (MCH) | `mch` | cbc | pg | pg×1; pg/cell×1 |  | 785-6 |  |
| Mean corpuscular haemoglobin concentration (MCHC) | `mchc` | cbc | g/L | g/dL×10; g/L×1 |  | 786-4 |  |
| Mean corpuscular hemoglobin concentration (MCHC) | `mchc` | cbc | g/L | g/dL×10; g/L×1 |  | 786-4 |  |
| Mean corpuscular volume (MCV) | `mcv` | cbc | fL | fL×1 |  | 787-2 |  |
| Monocytes (absolute) | `monocytes_abs` | cbc | 10^9/L | 10^3/µL×1; /µL×0.001; 10^9/L×1; /mm³×0.001; 10^3/mm³×1; G/L×1 |  | 26484-6 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Monocytes (absolute, flow panel) | `monocytes_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26484-6 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Monocytes (flow cytometry) (absolute) | `monocytes_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26484-6 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Monocytes (%) | `monocytes_pct` | cbc | % | %×1; % of leukocytes×1 |  | 26485-3 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Monocytes (%, flow panel) | `monocytes_pct` | cbc | % | %×1 |  | 26485-3 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Monocytes (flow cytometry) (%) | `monocytes_pct` | cbc | % | % of leukocytes×1 |  | 26485-3 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Mean platelet volume (MPV) | `mpv` | cbc | fL | fL×1 |  | 32623-1 |  |
| Neutrophil granularity intensity (NEUT-GI) | `neut_gi` | cbc | SI | SI×1 |  |  | Sysmex scatter-intensity units. |
| Neutrophil reactivity intensity (NEUT-RI) | `neut_ri` | cbc | FI | FI×1 |  |  | Sysmex fluorescence-intensity units. |
| Neutrophils (absolute) | `neutrophils_abs` | cbc | 10^9/L | 10^3/µL×1; /µL×0.001; 10^9/L×1; /mm³×0.001; 10^3/mm³×1; G/L×1 |  | 26499-4 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Neutrophils (absolute, flow panel) | `neutrophils_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26499-4 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Neutrophils (flow cytometry) (absolute) | `neutrophils_abs` | cbc | 10^9/L | /mm³×0.001 |  | 26499-4 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Band neutrophils (%) | `neutrophils_band_pct` | cbc | % |  |  |  | Manual differential; values printed as "-" (none seen). |
| Neutrophils (%) | `neutrophils_pct` | cbc | % | %×1; % of leukocytes×1 |  | 26511-6 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Neutrophils (%, flow panel) | `neutrophils_pct` | cbc | % | %×1 |  | 26511-6 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Neutrophils (flow cytometry) (%) | `neutrophils_pct` | cbc | % | % of leukocytes×1 |  | 26511-6 | Includes the leukocyte differential printed in flow-cytometry immune panels. |
| Segmented neutrophils (absolute) | `neutrophils_seg_abs` | cbc | 10^9/L | 10^3/µL×1 |  |  |  |
| Segmented neutrophils (%) | `neutrophils_seg_pct` | cbc | % | %×1 |  |  |  |
| Nucleated red blood cells (absolute) | `nrbc_abs` | cbc | 10^9/L | 10^3/µL×1; 10^9/L×1 |  |  |  |
| Nucleated red blood cells (%) | `nrbc_pct` | cbc | % | %×1 |  |  |  |
| Platelet large cell ratio (P-LCR) | `p_lcr` | cbc | % | %×1 |  |  |  |
| Platelet distribution width (PDW) | `pdw` | cbc | fL | fL×1 |  |  | Some labs print PDW in '%' (or with no unit, range '8-65 %'); that is an analyser-specific scale, not fL, so those rows are not converted. |
| Plateletcrit | `plateletcrit` | cbc | % | %×1 |  |  |  |
| Plateletcrit (PCT) | `plateletcrit` | cbc | % | %×1 |  |  |  |
| Platelets | `platelets` | cbc | 10^9/L | 10^3/µL×1; 10^9/L×1; /mm³×0.001; 10^3/mm³×1; G/L×1; x10^3/mm³×1 |  | 777-3 |  |
| Red blood cells | `rbc` | cbc | 10^12/L | 10^6/µL×1; 10^12/L×1; 10^6/mm³×1; million/µL×1; x10^6/mm³×1; T/L×1 |  | 789-8 |  |
| Red blood cell morphology | `rbc_morphology` | cbc |  |  |  |  | Units kept as printed (qualitative, not converted): LMF. |
| RDW-CV | `rdw_cv` | cbc | % | %×1; ∅×1 |  | 788-0 | RDW reported in % is the coefficient-of-variation form (RDW-CV); 'RDW' and 'RDW-CV' mapped together. RDW-SD (fL) is a separate analyte. |
| Red cell distribution width (RDW) | `rdw_cv` | cbc | % | %×1; ∅×1 |  | 788-0 | RDW reported in % is the coefficient-of-variation form (RDW-CV); 'RDW' and 'RDW-CV' mapped together. RDW-SD (fL) is a separate analyte. |
| Red cell distribution width (RDW-CV) | `rdw_cv` | cbc | % | %×1; ∅×1 |  | 788-0 | RDW reported in % is the coefficient-of-variation form (RDW-CV); 'RDW' and 'RDW-CV' mapped together. RDW-SD (fL) is a separate analyte. |
| RDW-SD | `rdw_sd` | cbc | fL | fL×1 |  | 21000-5 |  |
| Red cell distribution width (RDW-SD) | `rdw_sd` | cbc | fL | fL×1 |  | 21000-5 |  |
| Reactive lymphocytes (absolute) | `re_lymp_abs` | cbc | 10^9/L | 10^9/L×1 |  |  |  |
| Reactive lymphocytes (%) | `re_lymp_pct` | cbc | % | %×1 |  |  |  |
| Leukocytes | `wbc` | cbc | 10^9/L | 10^3/µL×1; /mm³×0.001; 10^9/L×1 |  | 26464-8 |  |
| White blood cells | `wbc` | cbc | 10^9/L | 10^3/µL×1; 10^9/L×1; /mm³×0.001; 10^3/mm³×1; /mm3×0.001; G/L×1 |  | 26464-8 |  |
| White blood cells (flow cytometry) | `wbc` | cbc | 10^9/L | /mm³×0.001; cells/µL×0.001 |  | 26464-8 |  |
| White blood cells (flow panel) | `wbc` | cbc | 10^9/L | /mm³×0.001 |  | 26464-8 |  |
| White blood cells (leukocytes) | `wbc` | cbc | 10^9/L | 10^9/L×1; 10^3/µL×1 |  | 26464-8 |  |
| Anion gap | `anion_gap` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Actual base excess (ABE) | `base_excess_venous` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Base excess (venous) | `base_excess_venous` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Bicarbonate | `bicarbonate` | chemistry | mmol/L | mmol/L×1 |  | 1963-8 |  |
| Calcium | `calcium` | chemistry | mmol/L | mg/dL×0.2495; mmol/L×1 |  | 2000-8 |  |
| Calcium (total) | `calcium` | chemistry | mmol/L | mg/dL×0.2495 |  | 2000-8 |  |
| Calcium (albumin-corrected) | `calcium_corrected` | chemistry | mmol/L | mg/dL×0.2495 |  |  |  |
| Calcium (ionised) | `calcium_ionized` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Ionized calcium | `calcium_ionized` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Ionized calcium (pH-adjusted to 7.4) | `calcium_ionized_ph74` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Ionized calcium (pH-corrected) | `calcium_ionized_ph74` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Chloride | `chloride` | chemistry | mmol/L | mmol/L×1; mEq/L×1 |  | 2075-0 |  |
| Carbon dioxide (total) | `co2_total` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Creatinine | `creatinine` | chemistry | µmol/L | mg/dL×88.4; µmol/L×1 |  | 14682-9 | The single 'g/dL' row (Vithas 2025-01-31, 32.6, ref 33-36) is an MCHC value printed under the label 'Creatinina'; not converted. |
| Estimated glomerular filtration rate (eGFR) | `egfr` | chemistry | mL/min/1.73m² | mL/min×1; ∅×1 |  |  | Equation not printed (Vithas, CanadaHosp, Providence); kept apart from CKD-EPI and MDRD. Labs printing 'mL/min' (or no unit) report the same BSA-normalised eGFR; treated as mL/min/1.73m². |
| eGFR | `egfr` | chemistry | mL/min/1.73m² | mL/min×1; mL/min/1.73m2×1; ∅×1 |  |  | Equation not printed (Vithas, CanadaHosp, Providence); kept apart from CKD-EPI and MDRD. Labs printing 'mL/min' (or no unit) report the same BSA-normalised eGFR; treated as mL/min/1.73m². |
| Estimated glomerular filtration rate (CKD-EPI creatinine 2009) | `egfr_ckdepi` | chemistry | mL/min/1.73m² | mL/min/1.73m²×1; ∅×1 |  |  | CKD-EPI creatinine equation (2009 where stated). Labs printing 'mL/min' (or no unit) report the same BSA-normalised eGFR; treated as mL/min/1.73m². Values printed as '>90' are censored. |
| Estimated glomerular filtration rate (CKD-EPI) | `egfr_ckdepi` | chemistry | mL/min/1.73m² | ∅×1 |  |  | CKD-EPI creatinine equation (2009 where stated). Labs printing 'mL/min' (or no unit) report the same BSA-normalised eGFR; treated as mL/min/1.73m². Values printed as '>90' are censored. |
| Estimated glomerular filtration rate (eGFR, CKD-EPI) | `egfr_ckdepi` | chemistry | mL/min/1.73m² | ∅×1 |  |  | CKD-EPI creatinine equation (2009 where stated). Labs printing 'mL/min' (or no unit) report the same BSA-normalised eGFR; treated as mL/min/1.73m². Values printed as '>90' are censored. |
| eGFR (CKD-EPI 2009, creatinine) | `egfr_ckdepi` | chemistry | mL/min/1.73m² | mL/min/1.73m²×1; mL/min/1.73m2×1; ∅×1 |  |  | CKD-EPI creatinine equation (2009 where stated). Labs printing 'mL/min' (or no unit) report the same BSA-normalised eGFR; treated as mL/min/1.73m². Values printed as '>90' are censored. |
| eGFR (CKD-EPI creatinine 2009) | `egfr_ckdepi` | chemistry | mL/min/1.73m² | mL/min/1.73m^2×1; mL/min/1.73m²×1; ∅×1 |  |  | CKD-EPI creatinine equation (2009 where stated). Labs printing 'mL/min' (or no unit) report the same BSA-normalised eGFR; treated as mL/min/1.73m². Values printed as '>90' are censored. |
| eGFR (CKD-EPI) | `egfr_ckdepi` | chemistry | mL/min/1.73m² | mL/min/1.73m²×1; mL/min×1; mL/min/1.73m2×1; mL/min/1.73 m2×1; ∅×1 |  |  | CKD-EPI creatinine equation (2009 where stated). Labs printing 'mL/min' (or no unit) report the same BSA-normalised eGFR; treated as mL/min/1.73m². Values printed as '>90' are censored. |
| eGFR (interpretive comment) | `egfr_comment` | chemistry |  |  |  |  |  |
| eGFR (MDRD) | `egfr_mdrd` | chemistry | mL/min/1.73m² | mL/min/1.73m2×1; mL/min/1.73m²×1; ∅×1 |  | 33914-3 | Labs printing 'mL/min' (or no unit) report the same BSA-normalised eGFR; treated as mL/min/1.73m². Values printed as '>60' are censored. |
| Glucose | `glucose` | chemistry | mmol/L | mg/dL×0.0555; mmol/L×1 |  | 14749-6 | Fasting and random results mapped together; fasting status is per record. One Eurofins 2026-05-27 row valued 'Negative' (no unit) is a urine-dipstick result printed as 'Glucosa'; one CanadaHosp row is labelled 'Glucose; Bld'. |
| Glucose (random) | `glucose` | chemistry | mmol/L | mmol/L×1 |  | 14749-6 | Fasting and random results mapped together; fasting status is per record. |
| Glucose (whole blood) | `glucose_wb` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Standard bicarbonate | `hco3_std_venous` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Bicarbonate (HCO3) | `hco3_venous` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Bicarbonate (venous) | `hco3_venous` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Lactate | `lactate` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Lactate (whole blood) | `lactate` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Magnesium | `magnesium` | chemistry | mmol/L | mg/dL×0.4114; mmol/L×1 |  |  |  |
| Osmolality (calculated) | `osmolality_calc` | chemistry | mOsm/kg | mOsm/kg×1 |  |  |  |
| pCO2 (venous) | `pco2_venous` | chemistry | mmHg | mmHg×1 |  |  |  |
| pH (venous) | `ph_venous` | chemistry | pH | ∅×1 |  |  |  |
| Phosphate (inorganic) | `phosphate` | chemistry | mmol/L | mg/dL×0.3229 |  |  |  |
| Phosphorus | `phosphate` | chemistry | mmol/L | mg/dL×0.3229 |  |  |  |
| Phosphorus (inorganic) | `phosphate` | chemistry | mmol/L | mg/dL×0.3229 |  |  |  |
| pO2 (venous) | `po2_venous` | chemistry | mmHg | mmHg×1 |  |  |  |
| Potassium | `potassium` | chemistry | mmol/L | mmol/L×1; mEq/L×1 |  | 2823-3 |  |
| Potassium (whole blood) | `potassium_wb` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Standard base excess (SBE) | `sbe_venous` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Oxygen saturation (venous) | `so2_venous` | chemistry | % | %×1 |  |  |  |
| Sodium | `sodium` | chemistry | mmol/L | mmol/L×1; mEq/L×1; ∅×1 |  | 2951-2 | A few CanadaHosp rows are labelled 'Sodium; Bld'; one narrative value (no unit) is taken as mmol/L. |
| Sodium (whole blood) | `sodium_wb` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Total CO2 (TCO2) | `tco2_venous` | chemistry | mmol/L | mmol/L×1 |  |  |  |
| Blood urea nitrogen (BUN) | `urea` | chemistry | mmol/L | mg/dL×0.357 |  |  | Urea mg/dL x 0.1665 = mmol/L. BUN (urea nitrogen) mg/dL x 0.357 = urea mmol/L and is mapped here with its own factor. |
| Urea | `urea` | chemistry | mmol/L | mg/dL×0.1665; mmol/L×1 |  |  | Urea mg/dL x 0.1665 = mmol/L. BUN (urea nitrogen) mg/dL x 0.357 = urea mmol/L and is mapped here with its own factor. |
| Uric acid | `uric_acid` | chemistry | µmol/L | mg/dL×59.48; µmol/L×1 |  | 14933-6 |  |
| Activated partial thromboplastin time (APTT) | `aptt` | coagulation | s | sec×1 |  | 3173-2 | Reagent-dependent seconds; aPTT ratio is more comparable across labs. |
| Activated partial thromboplastin time (aPTT) | `aptt` | coagulation | s | s×1; seconds×1 |  | 3173-2 | Reagent-dependent seconds; aPTT ratio is more comparable across labs. |
| Partial thromboplastin time (PTT) | `aptt` | coagulation | s | s×1 |  | 3173-2 | Reagent-dependent seconds; aPTT ratio is more comparable across labs. |
| APTT ratio | `aptt_ratio` | coagulation | ratio | ∅×1 |  |  |  |
| aPTT ratio | `aptt_ratio` | coagulation | ratio | ratio×1; ∅×1 |  |  |  |
| D-dimer | `d_dimer` | coagulation |  |  | yes |  | D-dimer assays differ in calibration and unit type (FEU vs DDU) and are not harmonised; not converted across assays. Units kept as printed (assay-specific, not converted): ng/mL, µg/mL, µg/mL FEU. |
| Fibrinogen | `fibrinogen` | coagulation | g/L | g/L×1; mg/dL×0.01 |  | 3255-7 |  |
| Fibrinogen (derived) | `fibrinogen_derived` | coagulation | g/L | mg/dL×0.01 |  |  | PT-derived fibrinogen is not equivalent to Clauss fibrinogen; kept separate. |
| INR | `inr` | coagulation | ratio | ∅×1 |  | 6301-6 |  |
| International normalized ratio (INR) | `inr` | coagulation | ratio | ∅×1 |  | 6301-6 |  |
| Lupus anticoagulant, normalized dRVVT ratio | `la_drvvt_ratio` | coagulation | ratio | ∅×1 |  |  |  |
| Lupus anticoagulant, normalized SCT ratio | `la_sct_ratio` | coagulation | ratio | ∅×1 |  |  |  |
| Prothrombin activity | `pt_activity` | coagulation | % | %×1 |  |  | Quick index / 'índice de protrombina' (% activity) mapped together. |
| Prothrombin activity (Quick index) | `pt_activity` | coagulation | % | %×1 |  |  | Quick index / 'índice de protrombina' (% activity) mapped together. |
| Prothrombin index | `pt_activity` | coagulation | % | %×1 |  |  | Quick index / 'índice de protrombina' (% activity) mapped together. |
| Prothrombin index (activity) | `pt_activity` | coagulation | % | %×1 |  |  | Quick index / 'índice de protrombina' (% activity) mapped together. |
| Quick index (prothrombin activity) | `pt_activity` | coagulation | % | %×1 |  |  | Quick index / 'índice de protrombina' (% activity) mapped together. |
| Prothrombin time ratio | `pt_ratio` | coagulation | ratio | ratio×1; ∅×1 |  |  | Suspect rows: Eurofins from 2026-05-19 prints 'Ratio' values of 13.3-13.8 with no unit/range (looks like PT seconds, not a ratio); they pass the no-unit factor and should be reviewed. |
| Prothrombin time | `pt_seconds` | coagulation | s | s×1; seconds×1; sec×1 |  | 5902-2 | PT in seconds depends on the thromboplastin reagent; use INR for cross-lab comparison. |
| SARS-CoV-2 IgM | `sars_cov2_igm` | covid_serology |  |  | yes |  | Antigen not always stated (spike where stated). SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): index, AU/mL. |
| SARS-CoV-2 IgM (spike) | `sars_cov2_igm` | covid_serology |  |  | yes |  | Antigen not always stated (spike where stated). SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): index. |
| SARS-CoV-2 IgM antibodies | `sars_cov2_igm` | covid_serology |  |  | yes |  | Antigen not always stated (spike where stated). SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): index. |
| SARS-CoV-2 spike IgM | `sars_cov2_igm` | covid_serology |  |  | yes |  | Antigen not always stated (spike where stated). SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): index. |
| SARS-CoV-2 spike IgM (qualitative) | `sars_cov2_igm_qual` | covid_serology |  |  |  |  |  |
| SARS-CoV-2 IgG (nucleocapsid) | `sars_cov2_n_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL, index. |
| SARS-CoV-2 IgG anti-nucleocapsid | `sars_cov2_n_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): index. |
| SARS-CoV-2 anti-nucleocapsid IgG | `sars_cov2_n_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): index. |
| SARS-CoV-2 nucleocapsid (NCP) IgG antibodies | `sars_cov2_n_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): ratio. |
| SARS-CoV-2 nucleocapsid IgG | `sars_cov2_n_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): index. |
| SARS-CoV-2 nucleocapsid IgG antibodies | `sars_cov2_n_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): index. |
| SARS-CoV-2 IgG (S-RBD) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 IgG (S-RBD), BAU | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 IgG (S1) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 IgG (S1/RBD) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 IgG anti-spike | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 IgG anti-spike RBD | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 IgG anti-spike RBD (BAU) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 IgG anti-spike S1 (RBD) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 S-RBD IgG | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 S-RBD IgG (BAU) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 anti-spike (trimeric S) IgG | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 anti-spike IgG | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 anti-spike RBD IgG | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): UA/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 anti-spike RBD IgG (BAU) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 anti-spike S1 IgG | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike IgG | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike IgG (Abbott) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike IgG antibodies | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike RBD IgG | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike RBD IgG (BAU) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike RBD IgG antibodies | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): UA/mL, BAU/mL, AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike RBD IgG antibodies (BAU) | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): BAU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike S1 IgG | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike S1 IgG antibodies | `sars_cov2_spike_igg` | covid_serology |  |  | yes |  | SARS-CoV-2 antibody results are assay-specific (Abbott S-RBD AU/mL, the same result re-expressed in BAU/mL, S1 or N assays with AU/mL or index, DiaSorin trimeric BAU/mL); never convert between them. Split series by lab AND unit: some labs print the same sample in both AU/mL and BAU/mL. Units kept as printed (assay-specific, not converted): AU/mL. Eurofins (Abbott, BAU = AU × 0.142): reports up to March 2026 print correct AU/BAU pairs. From May 2026 the paired reports appear to print the BAU value under 'AU/mL' and a second, falsely low conversion under 'BAU/mL' (≈160–240); Eurofins' BAU-only reports of the same period (≈1,100–1,760 BAU/mL) are consistent with the 'AU' figure. See per-record data-quality notes. |
| SARS-CoV-2 spike IgG (qualitative) | `sars_cov2_spike_igg_qual` | covid_serology |  |  |  |  | Qualitative interpretation printed alongside the quantitative value. |
| NK/NKT-cell IFN-γ response to SARS-CoV-2 nucleocapsid + membrane (N+M) proteins | `sars_cov2_nk_nm` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 cellular response: NK and NKT cells (N+M) | `sars_cov2_nk_nm` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 nucleocapsid+membrane-stimulated NK and NKT cells (IFN-γ) | `sars_cov2_nk_nm` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| NK/NKT-cell IFN-γ response to SARS-CoV-2 spike (S) protein | `sars_cov2_nk_s` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 cellular response: NK and NKT cells (spike) | `sars_cov2_nk_s` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 spike-stimulated NK and NKT cells (IFN-γ) | `sars_cov2_nk_s` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| CD4+ T-cell IFN-γ response to SARS-CoV-2 nucleocapsid + membrane (N+M) proteins | `sars_cov2_tcell_cd4_nm` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 T-cell response: CD4+ (N+M) | `sars_cov2_tcell_cd4_nm` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 nucleocapsid+membrane-specific CD4+ T cells (IFN-γ) | `sars_cov2_tcell_cd4_nm` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| CD4+ T-cell IFN-γ response to SARS-CoV-2 spike (S) protein | `sars_cov2_tcell_cd4_s` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 T-cell response: CD4+ (spike) | `sars_cov2_tcell_cd4_s` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 spike-specific CD4+ T cells (IFN-γ) | `sars_cov2_tcell_cd4_s` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| CD8+ T-cell IFN-γ response to SARS-CoV-2 nucleocapsid + membrane (N+M) proteins | `sars_cov2_tcell_cd8_nm` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 T-cell response: CD8+ (N+M) | `sars_cov2_tcell_cd8_nm` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 nucleocapsid+membrane-specific CD8+ T cells (IFN-γ) | `sars_cov2_tcell_cd8_nm` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| CD8+ T-cell IFN-γ response to SARS-CoV-2 spike (S) protein | `sars_cov2_tcell_cd8_s` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 T-cell response: CD8+ (spike) | `sars_cov2_tcell_cd8_s` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| SARS-CoV-2 spike-specific CD8+ T cells (IFN-γ) | `sars_cov2_tcell_cd8_s` | covid_tcell | counts | counts×1 |  |  | Teletest SARS-CoV-2 cellular-immunity assay (IFN-γ-producing cells after antigen stimulation); single lab, counts per assay protocol. |
| AMPA1/AMPA2 receptor antibodies, CSF | `csf_ampar_ab` | csf |  |  |  |  | CSF specimen; qualitative/titre result. |
| CASPR2 antibodies, CSF | `csf_caspr2_ab` | csf |  |  |  |  | CSF specimen; qualitative/titre result. |
| DPPX antibodies, CSF | `csf_dppx_ab` | csf |  |  |  |  | CSF specimen; qualitative/titre result. |
| GABA-A receptor antibodies | `csf_gabaar_ab` | csf |  |  |  |  | CSF specimen; qualitative/titre result. |
| GABA-B receptor antibodies, CSF | `csf_gababr_ab` | csf |  |  |  |  | CSF specimen; qualitative/titre result. |
| LGI1 antibodies, CSF | `csf_lgi1_ab` | csf |  |  |  |  | CSF specimen; qualitative/titre result. |
| mGluR1 antibodies, CSF | `csf_mglur1_ab` | csf |  |  |  |  | CSF specimen; qualitative/titre result. |
| NMDA receptor antibodies, CSF | `csf_nmdar_ab` | csf |  |  |  |  | CSF specimen; qualitative/titre result. |
| Oligoclonal bands (IgG), CSF | `csf_oligoclonal_bands` | csf |  |  |  |  | CSF specimen; qualitative/titre result. |
| GM-CSF | `gm_csf` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Granulocyte-macrophage colony-stimulating factor (GM-CSF) | `gm_csf` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interferon alpha | `ifn_alpha` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interferon alpha (IFN-α) | `ifn_alpha` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interferon gamma | `ifn_gamma` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interferon gamma (IFN-γ) | `ifn_gamma` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-1 (IL-1) | `il1` | cytokines |  |  | yes |  | Lab printed only "Interleukina 1"; isoform not stated, kept apart from IL-1β. Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin 10 (IL-10) | `il10` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-10 (IL-10) | `il10` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin 12p70 (IL-12p70) | `il12p70` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-12 p70 (IL-12p70) | `il12p70` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-12p70 (IL-12p70) | `il12p70` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin 17A (IL-17A) | `il17a` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-17A (IL-17A) | `il17a` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin 1 beta (IL-1β) | `il1b` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-1 beta (IL-1β) | `il1b` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin 2 (IL-2) | `il2` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-2 (IL-2) | `il2` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin 4 (IL-4) | `il4` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-4 (IL-4) | `il4` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin 5 (IL-5) | `il5` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-5 (IL-5) | `il5` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin 6 (IL-6) | `il6` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-6 (IL-6) | `il6` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-8 (IL-8) | `il8` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin 9 (IL-9) | `il9` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Interleukin-9 (IL-9) | `il9` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Soluble interleukin-2 receptor (IL-2R) | `sil2r` | cytokines |  |  | yes |  | Teletest prints this in '%' on whole blood (implausible for a soluble receptor, normally U/mL or pg/mL); recorded as printed and not converted. Units kept as printed (assay-specific, not converted): %. |
| Soluble interleukin-2 receptor (sIL-2R / CD25) | `sil2r` | cytokines |  |  | yes |  | Teletest prints this in '%' on whole blood (implausible for a soluble receptor, normally U/mL or pg/mL); recorded as printed and not converted. Units kept as printed (assay-specific, not converted): %. |
| Soluble interleukin-2 receptor (sIL-2R) | `sil2r` | cytokines |  |  | yes |  | Teletest prints this in '%' on whole blood (implausible for a soluble receptor, normally U/mL or pg/mL); recorded as printed and not converted. Units kept as printed (assay-specific, not converted): %. |
| Tumor necrosis factor (TNF) | `tnf_alpha` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Tumor necrosis factor alpha (TNF-α) | `tnf_alpha` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| Tumour necrosis factor alpha (TNF-α) | `tnf_alpha` | cytokines |  |  | yes |  | Cytokine immunoassays (multiplex bead flow cytometry, ECLIA, ELISA) are not harmonised; trends split per lab/assay. Units kept as printed (assay-specific, not converted): pg/mL. |
| ACTH | `acth` | hormones | pmol/L | pg/mL×0.2202 |  | 2141-0 | Collection time matters (diurnal rhythm). |
| Androstenedione | `androstenedione` | hormones | nmol/L | ng/mL×3.492 |  |  |  |
| Beta-hCG | `beta_hcg` | hormones | IU/L | mIU/mL×1 |  |  |  |
| Bioavailable testosterone (calculated) | `bioavailable_testosterone_calc` | hormones | nmol/L | ng/mL×3.467 |  |  |  |
| Bioavailable testosterone (calculated, %) | `bioavailable_testosterone_calc_pct` | hormones | % | %×1 |  |  |  |
| Cortisol | `cortisol` | hormones | nmol/L | µg/dL×27.59; mcg/dL×27.59 |  |  | Collection time matters (diurnal rhythm); see the record collection_time. |
| Cortisol (serum) | `cortisol` | hormones | nmol/L | µg/dL×27.59 |  |  | Collection time matters (diurnal rhythm); see the record collection_time. |
| Dehydroepiandrosterone (DHEA) | `dhea` | hormones | nmol/L | ng/mL×3.467 |  |  |  |
| DHEA sulfate (DHEA-S) | `dhea_s` | hormones | µmol/L | µmol/L×1; µg/mL×2.714 |  |  |  |
| Dehydroepiandrosterone sulfate (DHEA-S) | `dhea_s` | hormones | µmol/L | µg/dL×0.02714 |  |  |  |
| Dihydrotestosterone (DHT) | `dht` | hormones | nmol/L | ng/mL×3.443; pg/mL×0.003443 |  |  |  |
| Estradiol | `estradiol` | hormones | pmol/L | pg/mL×3.671 |  | 14715-7 |  |
| Free androgen index | `free_androgen_index` | hormones | index | ∅×1 |  |  |  |
| Free androgen index (testosterone/SHBG) | `free_androgen_index` | hormones | index | ∅×1 |  |  |  |
| Free testosterone | `free_testosterone` | hormones |  |  | yes |  | Direct (analogue) immunoassays and other methods for free testosterone are not comparable with each other or with calculated free testosterone. Units kept as printed (assay-specific, not converted): pg/mL, nmol/L. |
| Testosterone (free) | `free_testosterone` | hormones |  |  | yes |  | Direct (analogue) immunoassays and other methods for free testosterone are not comparable with each other or with calculated free testosterone. Units kept as printed (assay-specific, not converted): pg/mL. |
| Free testosterone (calculated) | `free_testosterone_calc` | hormones | nmol/L | ng/mL×3.467 |  |  |  |
| Free testosterone (calculated, %) | `free_testosterone_calc_pct` | hormones | % | %×1 |  |  |  |
| Follicle-stimulating hormone (FSH) | `fsh` | hormones | IU/L | mU/mL×1; mIU/mL×1 |  | 15067-2 |  |
| Insulin-like growth factor 1 (IGF-1) | `igf1` | hormones | ng/mL | ng/mL×1 |  |  |  |
| Luteinizing hormone (LH) | `lh` | hormones | IU/L | mU/mL×1; mIU/mL×1 |  | 10501-5 |  |
| Prolactin | `prolactin` | hormones | µg/L | ng/mL×1 |  | 2842-3 | Kept in mass units; conversion to mIU/L depends on the calibrator. |
| Parathyroid hormone (intact) | `pth_intact` | hormones | pmol/L | pg/mL×0.106; pmol/L×1 |  |  |  |
| Sex hormone-binding globulin (SHBG) | `shbg` | hormones | nmol/L | nmol/L×1 |  | 13967-5 |  |
| Testosterone | `testosterone` | hormones | nmol/L | ng/dL×0.03467 |  | 14913-8 |  |
| Testosterone (total) | `testosterone` | hormones | nmol/L | ng/mL×3.467; ng/dL×0.03467 |  | 14913-8 |  |
| Testosterone, total | `testosterone` | hormones | nmol/L | ng/mL×3.467 |  | 14913-8 |  |
| B1a B cells | `b1a_pct` | immune_cells | % | %×1 |  |  | Teletest prints a bare % (sub-line of B cells; denominator presumed B cells). |
| B1a B cells (%) | `b1a_pct` | immune_cells | % | %×1 |  |  | Teletest prints a bare % (sub-line of B cells; denominator presumed B cells). |
| B1a cells | `b1a_pct` | immune_cells | % | %×1 |  |  | Teletest prints a bare % (sub-line of B cells; denominator presumed B cells). |
| B1a cells (%) | `b1a_pct` | immune_cells | % | %×1 |  |  | Teletest prints a bare % (sub-line of B cells; denominator presumed B cells). |
| B1a lymphocytes (%) | `b1a_pct` | immune_cells | % | %×1 |  |  | Teletest prints a bare % (sub-line of B cells; denominator presumed B cells). |
| B cells (absolute) | `b_abs` | immune_cells | cells/µL | /mm³×1 |  |  |  |
| B lymphocytes | `b_abs` | immune_cells | cells/µL | /mm³×1 |  |  |  |
| B lymphocytes (absolute) | `b_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  |  |
| CD19+ B cells (absolute) | `b_abs` | immune_cells | cells/µL | /µL×1; cells/µL×1 |  |  |  |
| B cells (%) | `b_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1; % of total lymphocytes×1 |  |  |  |
| B lymphocytes (%) | `b_pct` | immune_cells | % of lymphocytes | % of total lymphocytes×1; % of lymphocytes×1 |  |  |  |
| B lymphocytes, percentage | `b_pct` | immune_cells | % of lymphocytes | % of total lymphocytes×1 |  |  |  |
| CD19+ B cells (%) | `b_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| CD19+CD5+ B cells (absolute) | `cd19_cd5_abs` | immune_cells | cells/µL | /µL×1 |  |  |  |
| CD19+CD5+ B cells (%) | `cd19_cd5_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| CD3+ T cells (absolute) | `cd3_abs` | immune_cells | cells/µL | /mm³×1; /µL×1; cells/µL×1 |  |  |  |
| T cells (CD3+) (absolute) | `cd3_abs` | immune_cells | cells/µL | /mm³×1 |  |  |  |
| T lymphocytes (CD3+) | `cd3_abs` | immune_cells | cells/µL | /mm³×1 |  |  |  |
| T lymphocytes (CD3+) (absolute) | `cd3_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  |  |
| Activated T cells (CD3+HLA-DR+) (absolute) | `cd3_hladr_abs` | immune_cells | cells/µL | /µL×1; cells/µL×1 |  |  |  |
| Activated T cells (CD3+HLA-DR+) (%) | `cd3_hladr_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| CD3+ T cells (%) | `cd3_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| T cells (CD3+) (%) | `cd3_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1; % of total lymphocytes×1; %×1 |  |  |  |
| T lymphocytes (CD3+) (%) | `cd3_pct` | immune_cells | % of lymphocytes | % of total lymphocytes×1; %×1; % of lymphocytes×1 |  |  |  |
| T lymphocytes (CD3+), percentage | `cd3_pct` | immune_cells | % of lymphocytes | % of total lymphocytes×1 |  |  |  |
| CD4+ T cells (absolute) | `cd4_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1; /µL×1; cells/µL×1 |  |  |  |
| CD4+ T lymphocytes | `cd4_abs` | immune_cells | cells/µL | /mm³×1 |  |  |  |
| CD4+ T lymphocytes (absolute) | `cd4_abs` | immune_cells | cells/µL | /mm³×1 |  |  |  |
| Activated CD4+ T cells (absolute) | `cd4_activated_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD4+ T lymphocytes | `cd4_activated_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD4+ T lymphocytes (absolute) | `cd4_activated_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD4+ T cells (%) | `cd4_activated_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD4+ T lymphocytes (%) | `cd4_activated_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1; % of CD4+ T lymphocytes×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD4+ T lymphocytes, percentage | `cd4_activated_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Helper CD4+ T cells (CD4+CD29+) (absolute) | `cd4_cd29_abs` | immune_cells | cells/µL | /µL×1 |  |  |  |
| Helper-inducer CD4+ T cells (CD4+CD29+) (absolute) | `cd4_cd29_abs` | immune_cells | cells/µL | cells/µL×1 |  |  |  |
| CD4+CD29+/CD4+CD45RA+ ratio | `cd4_cd29_cd45ra_ratio` | immune_cells | ratio | index×1; ∅×1 |  |  |  |
| Helper CD4+ T cells (CD4+CD29+) (%) | `cd4_cd29_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| Helper-inducer CD4+ T cells (CD4+CD29+) (%) | `cd4_cd29_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| Naive CD4+ T cells (CD4+CD45RA+) (absolute) | `cd4_cd45ra_abs` | immune_cells | cells/µL | /µL×1; cells/µL×1 |  |  |  |
| Naive CD4+ T cells (CD4+CD45RA+) (%) | `cd4_cd45ra_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| CD4/CD8 ratio | `cd4_cd8_ratio` | immune_cells | ratio | ratio×1; index×1; ∅×1 |  |  | One Synlab row printed with unit '%' (implausible for a ratio); not converted. |
| Central memory CD4+ T cells | `cd4_cm_pct` | immune_cells | % | %×1 |  |  | Printed as a bare %; denominator presumed the parent CD4+/CD8+ population. |
| Central memory CD4+ T cells (%) | `cd4_cm_pct` | immune_cells | % | %×1 |  |  | Printed as a bare %; denominator presumed the parent CD4+/CD8+ population. |
| CD4 efficacy | `cd4_efficacy` | immune_cells |  |  |  |  | Lab interpretive text, not a measurement. |
| Effector memory CD4+ T cells | `cd4_em_pct` | immune_cells | % | %×1 |  |  | Printed as a bare %; denominator presumed the parent CD4+/CD8+ population. |
| Effector memory CD4+ T cells (%) | `cd4_em_pct` | immune_cells | % | %×1 |  |  | Printed as a bare %; denominator presumed the parent CD4+/CD8+ population. |
| CD4+ helper T cells (absolute) | `cd4_helper_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| CD4+ helper T lymphocytes (absolute) | `cd4_helper_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Helper (memory) CD4+ T cells (absolute) | `cd4_helper_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Helper (memory) CD4+ T lymphocytes | `cd4_helper_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Helper CD4+ T cells (absolute) | `cd4_helper_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| CD4 helper/naive ratio | `cd4_helper_naive_ratio` | immune_cells | ratio | ratio×1; ∅×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| CD4+ helper/naive ratio | `cd4_helper_naive_ratio` | immune_cells | ratio | ratio×1; ∅×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Helper/naive CD4+ T cell ratio | `cd4_helper_naive_ratio` | immune_cells | ratio | ratio×1; ∅×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| CD4+ helper T cells (%) | `cd4_helper_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| CD4+ helper T lymphocytes (%) | `cd4_helper_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Helper (memory) CD4+ T cells (%) | `cd4_helper_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Helper (memory) CD4+ T lymphocytes (%) | `cd4_helper_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T lymphocytes×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Helper (memory) CD4+ T lymphocytes, percentage | `cd4_helper_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Helper CD4+ T cells (%) | `cd4_helper_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD4+ T cells (CD4+HLA-DR+) (absolute) | `cd4_hladr_abs` | immune_cells | cells/µL | /µL×1; cells/µL×1 |  |  |  |
| Activated CD4+ T cells (CD4+HLA-DR+) (%) | `cd4_hladr_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| Naive CD4+ T cells (absolute) | `cd4_naive_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Naive CD4+ T lymphocytes | `cd4_naive_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Naive CD4+ T lymphocytes (absolute) | `cd4_naive_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Naive CD4+ T cells (%) | `cd4_naive_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Naive CD4+ T lymphocytes (%) | `cd4_naive_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1; % of CD4+ T lymphocytes×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Naive CD4+ T lymphocytes, percentage | `cd4_naive_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| CD4+ T cells (% of T cells) | `cd4_pct_t` | immune_cells | % of T cells | % of T cells×1 |  |  |  |
| CD4+ T cells (%) | `cd4_pct_t` | immune_cells | % of T cells | % of T cells×1; % of T lymphocytes×1; %×1 |  |  | This test name mixes two denominators: Teletest immune-panel rows are % of T (CD3+) cells, while AMB/Synlab and Teletest 'T4 (CD3/CD4)' rows are % of lymphocytes (unit '% of lymphocytes'). Only the %-of-T-cells units are mapped; '% of lymphocytes' rows are a different measure, are not converted, and would need their own test name to be trended. |
| CD4+ T lymphocytes (%) | `cd4_pct_t` | immune_cells | % of T cells | % of T lymphocytes×1; %×1 |  |  |  |
| CD4+ T lymphocytes, percentage | `cd4_pct_t` | immune_cells | % of T cells | % of T cells×1 |  |  |  |
| CD8+ T cells (absolute) | `cd8_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1; /µL×1; cells/µL×1 |  |  |  |
| CD8+ T lymphocytes | `cd8_abs` | immune_cells | cells/µL | /mm³×1 |  |  |  |
| CD8+ T lymphocytes (absolute) | `cd8_abs` | immune_cells | cells/µL | /mm³×1 |  |  |  |
| Activated CD8+ T cells (absolute) | `cd8_activated_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD8+ T lymphocytes | `cd8_activated_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD8+ T lymphocytes (absolute) | `cd8_activated_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD8+ T cells (%) | `cd8_activated_pct_cd8` | immune_cells | % of CD8+ T cells | % of CD8+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD8+ T lymphocytes (%) | `cd8_activated_pct_cd8` | immune_cells | % of CD8+ T cells | % of CD8+ T cells×1; % of CD8+ T lymphocytes×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated CD8+ T lymphocytes, percentage | `cd8_activated_pct_cd8` | immune_cells | % of CD8+ T cells | % of CD8+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| CD8 cytotoxic/suppressor ratio | `cd8_cd57_ratio` | immune_cells | ratio | ∅×1 |  |  | One row printed with unit '%' (implausible for a ratio); not converted. |
| CD8+CD57-/CD8+CD57+ ratio | `cd8_cd57_ratio` | immune_cells | ratio | ∅×1 |  |  | One row printed with unit '%' (implausible for a ratio); not converted. |
| Cytotoxic CD8+ T cells (CD8+CD57-) (absolute) | `cd8_cd57neg_abs` | immune_cells | cells/µL | /µL×1; cells/µL×1 |  |  |  |
| Cytotoxic CD8+ T cells (CD8+CD57-) (%) | `cd8_cd57neg_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| Suppressor CD8+ T cells (CD8+CD57+) (absolute) | `cd8_cd57pos_abs` | immune_cells | cells/µL | /µL×1; cells/µL×1 |  |  |  |
| Suppressor CD8+ T cells (CD8+CD57+) (%) | `cd8_cd57pos_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1; ∅×1 |  |  | One row printed without a unit; taken as % of lymphocytes. |
| Central memory CD8+ T cells | `cd8_cm_pct` | immune_cells | % | %×1 |  |  | Printed as a bare %; denominator presumed the parent CD4+/CD8+ population. |
| Central memory CD8+ T cells (%) | `cd8_cm_pct` | immune_cells | % | %×1 |  |  | Printed as a bare %; denominator presumed the parent CD4+/CD8+ population. |
| CD8 cytotoxic/senescent ratio | `cd8_cyto_senescent_ratio` | immune_cells | ratio | ratio×1; ∅×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| CD8+ cytotoxic/senescent ratio | `cd8_cyto_senescent_ratio` | immune_cells | ratio | ratio×1; ∅×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Cytotoxic/senescent CD8+ T cell ratio | `cd8_cyto_senescent_ratio` | immune_cells | ratio | ratio×1; ∅×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Cytotoxic CD8+ T cells (absolute) | `cd8_cytotoxic_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Cytotoxic CD8+ T lymphocytes | `cd8_cytotoxic_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Cytotoxic CD8+ T lymphocytes (absolute) | `cd8_cytotoxic_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Cytotoxic CD8+ T cells (%) | `cd8_cytotoxic_pct_cd8` | immune_cells | % of CD8+ T cells | % of CD8+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Cytotoxic CD8+ T lymphocytes (%) | `cd8_cytotoxic_pct_cd8` | immune_cells | % of CD8+ T cells | % of CD8+ T cells×1; % of CD8+ T lymphocytes×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Cytotoxic CD8+ T lymphocytes, percentage | `cd8_cytotoxic_pct_cd8` | immune_cells | % of CD8+ T cells | % of CD8+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| CD8 efficacy | `cd8_efficacy` | immune_cells |  |  |  |  | Lab interpretive text, not a measurement. |
| Effector memory CD8+ T cells | `cd8_em_pct` | immune_cells | % | %×1 |  |  | Printed as a bare %; denominator presumed the parent CD4+/CD8+ population. |
| Effector memory CD8+ T cells (%) | `cd8_em_pct` | immune_cells | % | %×1 |  |  | Printed as a bare %; denominator presumed the parent CD4+/CD8+ population. |
| Activated CD8+ T cells (CD8+HLA-DR+) (absolute) | `cd8_hladr_abs` | immune_cells | cells/µL | /µL×1; cells/µL×1 |  |  |  |
| Activated CD8+ T cells (CD8+HLA-DR+) (%) | `cd8_hladr_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| CD8+ T cells (% of T cells) | `cd8_pct_t` | immune_cells | % of T cells | % of T cells×1 |  |  |  |
| CD8+ T cells (%) | `cd8_pct_t` | immune_cells | % of T cells | % of T cells×1; % of T lymphocytes×1; %×1 |  |  | This test name mixes two denominators: Teletest immune-panel rows are % of T (CD3+) cells, while AMB/Synlab and Teletest 'T8 (CD3/CD8)' rows are % of lymphocytes (unit '% of lymphocytes'). Only the %-of-T-cells units are mapped; '% of lymphocytes' rows are a different measure, are not converted, and would need their own test name to be trended. |
| CD8+ T lymphocytes (%) | `cd8_pct_t` | immune_cells | % of T cells | % of T lymphocytes×1; %×1 |  |  |  |
| CD8+ T lymphocytes, percentage | `cd8_pct_t` | immune_cells | % of T cells | % of T cells×1 |  |  |  |
| Senescent CD8+ T cells (absolute) | `cd8_senescent_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Senescent CD8+ T lymphocytes | `cd8_senescent_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Senescent CD8+ T lymphocytes (absolute) | `cd8_senescent_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Senescent CD8+ T cells (%) | `cd8_senescent_pct_cd8` | immune_cells | % of CD8+ T cells | % of CD8+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Senescent CD8+ T lymphocytes (%) | `cd8_senescent_pct_cd8` | immune_cells | % of CD8+ T cells | % of CD8+ T cells×1; % of CD8+ T lymphocytes×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Senescent CD8+ T lymphocytes, percentage | `cd8_senescent_pct_cd8` | immune_cells | % of CD8+ T cells | % of CD8+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Global immune system reactivity | `immune_global_reactivity` | immune_cells |  |  |  |  | Lab interpretive text, not a measurement. |
| Humoral immunity | `immune_humoral` | immune_cells |  |  |  |  | Lab interpretive text, not a measurement. |
| Innate immunity | `immune_innate` | immune_cells |  |  |  |  | Lab interpretive text, not a measurement. |
| Selective immune system reactivity | `immune_selective_reactivity` | immune_cells |  |  |  |  | Lab interpretive text, not a measurement. |
| Immune tolerance | `immune_tolerance` | immune_cells |  |  |  |  | Lab interpretive text, not a measurement. |
| Immunotolerance | `immune_tolerance` | immune_cells |  |  |  |  | Lab interpretive text, not a measurement. |
| General lymphocyte profile | `lymphocyte_profile_report` | immune_cells |  |  |  |  | Lab interpretive text, not a measurement. |
| Classical monocytes | `mono_classical_pct` | immune_cells | % of monocytes | % of monocytes×1 |  |  |  |
| Classical monocytes (%) | `mono_classical_pct` | immune_cells | % of monocytes | % of monocytes×1; %×1 |  |  |  |
| Intermediate monocytes | `mono_intermediate_pct` | immune_cells | % of monocytes | % of monocytes×1 |  |  |  |
| Intermediate monocytes (%) | `mono_intermediate_pct` | immune_cells | % of monocytes | % of monocytes×1; %×1 |  |  |  |
| Non-classical monocytes | `mono_nonclassical_pct` | immune_cells | % of monocytes | % of monocytes×1 |  |  |  |
| Non-classical monocytes (%) | `mono_nonclassical_pct` | immune_cells | % of monocytes | % of monocytes×1; %×1 |  |  |  |
| NK1 cells (CD3- CD56+ CD16+ CD57+) (%) | `nk1_cd57_pct` | immune_cells | % | %×1 |  |  |  |
| NK cells | `nk_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest NK and AMB CD3-CD56+ NK mapped together (standard NK definition). The CD3-CD56+CD16+CD94+ "true NK" population is separate. |
| NK cells (CD3-CD56+) (absolute) | `nk_abs` | immune_cells | cells/µL | cells/µL×1 |  |  | Teletest NK and AMB CD3-CD56+ NK mapped together (standard NK definition). The CD3-CD56+CD16+CD94+ "true NK" population is separate. |
| NK cells (absolute) | `nk_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  | Teletest NK and AMB CD3-CD56+ NK mapped together (standard NK definition). The CD3-CD56+CD16+CD94+ "true NK" population is separate. |
| LAMP-1 (CD107a)+ NK cells | `nk_cd107a_pct` | immune_cells | % of NK cells | % of NK cells×1 |  |  |  |
| NK cells CD56+CD16+ (%) | `nk_cd56_cd16_pct` | immune_cells | % | %×1 |  |  |  |
| NK3 cells (CD3- CD56+ CD16+) (%) | `nk_cd56_cd16_pct` | immune_cells | % | %×1 |  |  |  |
| NK cells CD3- CD56+ CD16- (%) | `nk_cd56_cd16neg_pct` | immune_cells | % | %×1 |  |  |  |
| NK cells CD56+CD16- (%) | `nk_cd56_cd16neg_pct` | immune_cells | % | %×1 |  |  |  |
| NK cells CD3- CD56- CD16+ (%) | `nk_cd56neg_cd16_pct` | immune_cells | % | %×1 |  |  |  |
| NK cells CD56-CD16+ (%) | `nk_cd56neg_cd16_pct` | immune_cells | % | %×1 |  |  |  |
| CD57+ NK cells | `nk_cd57_pct` | immune_cells | % of NK cells | % of NK cells×1 |  |  |  |
| CD69+ NK cells | `nk_cd69_pct` | immune_cells | % of NK cells | % of NK cells×1 |  |  |  |
| NK cells (CD3-CD56+CD16+CD94+) (absolute) | `nk_cd94_abs` | immune_cells | cells/µL | /µL×1 |  |  |  |
| NK cells (CD3-CD56+CD16+CD94+) (%) | `nk_cd94_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| KIR2D+ NK cells | `nk_kir2d_pct` | immune_cells | % of NK cells | % of NK cells×1 |  |  |  |
| NKG2A+ NK cells | `nk_nkg2a_pct` | immune_cells | % of NK cells | % of NK cells×1 |  |  |  |
| NKG2C+ NK cells | `nk_nkg2c_pct` | immune_cells | % of NK cells | % of NK cells×1 |  |  |  |
| NKp46+ NK cells | `nk_nkp46_pct` | immune_cells | % of NK cells | % of NK cells×1 |  |  |  |
| NK cells (%) | `nk_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1; % of total lymphocytes×1; %×1 |  |  | Teletest NK and AMB CD3-CD56+ NK mapped together (standard NK definition). The CD3-CD56+CD16+CD94+ "true NK" population is separate. |
| NK cells (CD3-CD56+) (%) | `nk_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  | Teletest NK and AMB CD3-CD56+ NK mapped together (standard NK definition). The CD3-CD56+CD16+CD94+ "true NK" population is separate. |
| NK cells, percentage | `nk_pct` | immune_cells | % of lymphocytes | % of total lymphocytes×1 |  |  | Teletest NK and AMB CD3-CD56+ NK mapped together (standard NK definition). The CD3-CD56+CD16+CD94+ "true NK" population is separate. |
| NK cells, total (%) | `nk_pct` | immune_cells | % of lymphocytes | %×1 |  |  | Teletest NK and AMB CD3-CD56+ NK mapped together (standard NK definition). The CD3-CD56+CD16+CD94+ "true NK" population is separate. |
| NKT cells | `nkt_abs` | immune_cells | cells/µL | /mm³×1 |  |  |  |
| NKT cells (absolute) | `nkt_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  |  |
| NK2/NKT cells (CD3+ CD56+ CD16+) (%) | `nkt_cd16_pct` | immune_cells | % | %×1 |  |  |  |
| NKT cells CD3+CD56+CD16+ (%) | `nkt_cd16_pct` | immune_cells | % | %×1 |  |  |  |
| NKT cells (%) | `nkt_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1; % of total lymphocytes×1 |  |  |  |
| NKT cells, percentage | `nkt_pct` | immune_cells | % of lymphocytes | % of total lymphocytes×1 |  |  |  |
| NKT-like T cells (CD3+CD56+) (%) | `nkt_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| Activated T cells | `t_activated_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated T cells (absolute) | `t_activated_abs` | immune_cells | cells/µL | /mm³×1; /mm3×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated T lymphocytes | `t_activated_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated T lymphocytes (absolute) | `t_activated_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Th1/Th17 cells (%) | `th17_1_pct` | immune_cells | % of CD4+ T cells | %×1 |  |  |  |
| Th17/Th1 (Th1-like Th17) cells | `th17_1_pct` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  |  |
| Th17/Th1 (Th17.1) cells | `th17_1_pct` | immune_cells | % of CD4+ T cells | %×1 |  |  |  |
| Th17/Th1 (Th17.1) cells (%) | `th17_1_pct` | immune_cells | % of CD4+ T cells | %×1 |  |  |  |
| Th17/Th1 cells (%) | `th17_1_pct` | immune_cells | % of CD4+ T cells | %×1 |  |  |  |
| Th17 cells | `th17_pct` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1; %×1 |  |  |  |
| Th17 cells (%) | `th17_pct` | immune_cells | % of CD4+ T cells | %×1 |  |  |  |
| Th17/Treg ratio | `th17_treg_ratio` | immune_cells | ratio | ratio×1; ∅×1 |  |  |  |
| Th1 cells | `th1_pct` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1; %×1 |  |  |  |
| Th1 cells (%) | `th1_pct` | immune_cells | % of CD4+ T cells | %×1 |  |  |  |
| Th1/Th2 ratio | `th1_th2_ratio` | immune_cells | ratio | ratio×1; ∅×1 |  |  |  |
| Th22 cells | `th22_pct` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1; %×1 |  |  |  |
| Th22 cells (%) | `th22_pct` | immune_cells | % of CD4+ T cells | %×1 |  |  |  |
| Th2 cells | `th2_pct` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1; %×1 |  |  |  |
| Th2 cells (%) | `th2_pct` | immune_cells | % of CD4+ T cells | %×1 |  |  |  |
| Th9 cells | `th9_pct` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1; %×1 |  |  |  |
| Th9 cells (%) | `th9_pct` | immune_cells | % of CD4+ T cells | %×1 |  |  |  |
| Type 1 regulatory T cells (Tr1) | `tr1_pct` | immune_cells | % of Treg cells | % of Treg cells×1 |  |  |  |
| Regulatory T cells (Treg) | `treg_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Regulatory T cells (Treg) (absolute) | `treg_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Regulatory T cells (Tregs) (absolute) | `treg_abs` | immune_cells | cells/µL | /mm3×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Regulatory T cells (absolute) | `treg_abs` | immune_cells | cells/µL | /mm³×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Activated Treg cells | `treg_activated_pct` | immune_cells | % of Treg cells | % of Treg cells×1 |  |  |  |
| Regulatory T cells (CD4+CD25+CD127lo) (absolute) | `treg_cd25_cd127lo_abs` | immune_cells | cells/µL | /µL×1 |  |  |  |
| Regulatory T cells (CD4+CD25+CD127low) (absolute) | `treg_cd25_cd127lo_abs` | immune_cells | cells/µL | cells/µL×1 |  |  |  |
| Regulatory T cells (CD4+CD25+CD127lo) (%) | `treg_cd25_cd127lo_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| Regulatory T cells (CD4+CD25+CD127low) (%) | `treg_cd25_cd127lo_pct` | immune_cells | % of lymphocytes | % of lymphocytes×1 |  |  |  |
| Regulatory T cells (%) | `treg_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1; %×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Regulatory T cells (Treg) (%) | `treg_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1; %×1; % of CD4+ T lymphocytes×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Regulatory T cells (Treg), percentage | `treg_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Regulatory T cells (Tregs) (%) | `treg_pct_cd4` | immune_cells | % of CD4+ T cells | % of CD4+ T cells×1 |  |  | Teletest population definition (gating not printed); kept apart from phenotype-specified populations from other labs. |
| Resting Treg cells | `treg_resting_pct` | immune_cells | % of Treg cells | % of Treg cells×1 |  |  |  |
| Secreting Treg cells | `treg_secreting_pct` | immune_cells | % of Treg cells | % of Treg cells×1 |  |  |  |
| CD8+ T cells CTLA-4+ | `ctla4_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| CTLA-4 on CD8+ T cells | `ctla4_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| CTLA-4 on CD8+ T cells (%) | `ctla4_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| CTLA-4+ CD8+ T cells (%) | `ctla4_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| CTLA-4 on NK cells | `ctla4_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| CTLA-4 on NK cells (%) | `ctla4_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| CTLA-4+ NK cells (%) | `ctla4_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| NK cells CTLA-4+ | `ctla4_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| CTLA-4 on Treg cells | `ctla4_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| CTLA-4 on Treg cells (%) | `ctla4_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| CTLA-4+ regulatory T cells (%) | `ctla4_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| Regulatory T cells CTLA-4+ | `ctla4_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| CD8+ T cells LAG-3+ | `lag3_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| LAG-3 on CD8+ T cells | `lag3_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| LAG3 on CD8+ T cells (%) | `lag3_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| LAG3+ CD8+ T cells (%) | `lag3_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| LAG-3 on NK cells | `lag3_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| LAG3 on NK cells (%) | `lag3_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| LAG3+ NK cells (%) | `lag3_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| NK cells LAG-3+ | `lag3_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| LAG-3 on Treg cells | `lag3_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| LAG3 on Treg cells (%) | `lag3_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| LAG3+ regulatory T cells (%) | `lag3_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| Regulatory T cells LAG-3+ | `lag3_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| CD8+ T cells PD-1+ | `pd1_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| PD-1 on CD8+ T cells | `pd1_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| PD-1 on CD8+ T cells (%) | `pd1_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| PD-1+ CD8+ T cells (%) | `pd1_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| NK cells PD-1+ | `pd1_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| PD-1 on NK cells | `pd1_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| PD-1 on NK cells (%) | `pd1_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| PD-1+ NK cells (%) | `pd1_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| PD-1 on Treg cells | `pd1_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| PD-1 on Treg cells (%) | `pd1_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| PD-1+ regulatory T cells (%) | `pd1_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| Regulatory T cells PD-1+ | `pd1_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| CD8+ T cells TIGIT+ | `tigit_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| TIGIT on CD8+ T cells | `tigit_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| TIGIT on CD8+ T cells (%) | `tigit_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| TIGIT+ CD8+ T cells (%) | `tigit_cd8_pct` | immune_checkpoints | % of CD8+ T cells | % of CD8+ T cells×1 |  |  |  |
| NK cells TIGIT+ | `tigit_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| TIGIT on NK cells | `tigit_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| TIGIT on NK cells (%) | `tigit_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| TIGIT+ NK cells (%) | `tigit_nk_pct` | immune_checkpoints | % of NK cells | % of NK cells×1 |  |  |  |
| Regulatory T cells TIGIT+ | `tigit_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| TIGIT on Treg cells | `tigit_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| TIGIT on Treg cells (%) | `tigit_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| TIGIT+ regulatory T cells (%) | `tigit_treg_pct` | immune_checkpoints | % of Treg cells | % of Treg cells×1 |  |  |  |
| Complement C3 | `c3` | immunoglobulins_complement | g/L | mg/dL×0.01 |  | 4485-9 |  |
| Complement C4 | `c4` | immunoglobulins_complement | g/L | mg/dL×0.01 |  | 4498-2 |  |
| Free kappa light chains | `flc_kappa` | immunoglobulins_complement | mg/L | mg/dL×10 |  |  |  |
| Free lambda light chains | `flc_lambda` | immunoglobulins_complement | mg/L | mg/dL×10 |  |  |  |
| Free kappa/lambda ratio | `flc_ratio` | immunoglobulins_complement | ratio | ∅×1 |  |  |  |
| Immunoglobulin A (IgA) | `iga` | immunoglobulins_complement | g/L | mg/dL×0.01; g/L×1 |  | 2458-8 |  |
| Immunoglobulin E (IgE) | `ige` | immunoglobulins_complement | IU/mL |  |  | 19113-0 | Teletest prints total IgE in 'mg/dL', which is implausible (values/ranges match IU/mL); recorded as printed and not converted. |
| Immunoglobulin G (IgG) | `igg` | immunoglobulins_complement | g/L | mg/dL×0.01; g/L×1 |  | 2465-3 |  |
| Immunoglobulin M (IgM) | `igm` | immunoglobulins_complement | g/L | mg/dL×0.01; g/L×1 |  | 2472-9 |  |
| Total kappa/lambda ratio | `kappa_lambda_total_ratio` | immunoglobulins_complement | ratio | ∅×1 |  |  |  |
| Total kappa light chains | `kappa_total` | immunoglobulins_complement | g/L | mg/dL×0.01 |  |  |  |
| Total lambda light chains | `lambda_total` | immunoglobulins_complement | g/L | mg/dL×0.01 |  |  |  |
| Monoclonal protein band | `m_protein` | immunoglobulins_complement | g/L | g/L×1 |  |  |  |
| Serum immunotyping (immunoelectrophoresis) | `serum_immunofixation` | immunoglobulins_complement |  |  |  |  |  |
| Albumin (absolute) | `spep_albumin` | immunoglobulins_complement | g/L | g/dL×10 |  |  | Electrophoretic albumin (fraction % x total protein); not the same measure as dye-binding serum albumin. |
| Albumin (electrophoresis) | `spep_albumin` | immunoglobulins_complement | g/L | g/L×1 |  |  | Electrophoretic albumin (fraction % x total protein); not the same measure as dye-binding serum albumin. |
| Albumin (electrophoresis) (absolute) | `spep_albumin` | immunoglobulins_complement | g/L | g/dL×10 |  |  | Electrophoretic albumin (fraction % x total protein); not the same measure as dye-binding serum albumin. |
| Albumin (electrophoresis, absolute) | `spep_albumin` | immunoglobulins_complement | g/L | g/dL×10 |  |  | Electrophoretic albumin (fraction % x total protein); not the same measure as dye-binding serum albumin. |
| Albumin (%) | `spep_albumin_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Albumin (electrophoresis) (%) | `spep_albumin_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Albumin (electrophoresis, %) | `spep_albumin_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Alpha-1 globulin | `spep_alpha1` | immunoglobulins_complement | g/L | g/L×1 |  |  |  |
| Alpha-1 globulins (absolute) | `spep_alpha1` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Alpha-1 globulins (electrophoresis) (absolute) | `spep_alpha1` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Alpha-1 globulin (%) | `spep_alpha1_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Alpha-1 globulins (%) | `spep_alpha1_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Alpha-1 globulins (electrophoresis) (%) | `spep_alpha1_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Alpha-2 globulin | `spep_alpha2` | immunoglobulins_complement | g/L | g/L×1 |  |  |  |
| Alpha-2 globulins (absolute) | `spep_alpha2` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Alpha-2 globulins (electrophoresis) (absolute) | `spep_alpha2` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Alpha-2 globulin (%) | `spep_alpha2_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Alpha-2 globulins (%) | `spep_alpha2_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Alpha-2 globulins (electrophoresis) (%) | `spep_alpha2_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Beta globulins (electrophoresis) (absolute) | `spep_beta` | immunoglobulins_complement | g/L | g/dL×10 |  |  | Combined beta fraction (beta-1 + beta-2) where the lab does not split it. |
| Beta-1 globulin | `spep_beta1` | immunoglobulins_complement | g/L | g/L×1 |  |  |  |
| Beta-1 globulins (absolute) | `spep_beta1` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Beta-1 globulins (electrophoresis) (absolute) | `spep_beta1` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Beta-1 globulin (%) | `spep_beta1_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Beta-1 globulins (%) | `spep_beta1_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Beta-1 globulins (electrophoresis) (%) | `spep_beta1_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Beta-2 globulin | `spep_beta2` | immunoglobulins_complement | g/L | g/L×1 |  |  |  |
| Beta-2 globulins (absolute) | `spep_beta2` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Beta-2 globulins (electrophoresis) (absolute) | `spep_beta2` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Beta-2 globulin (%) | `spep_beta2_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Beta-2 globulins (%) | `spep_beta2_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Beta-2 globulins (electrophoresis) (%) | `spep_beta2_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Beta globulins (electrophoresis) (%) | `spep_beta_pct` | immunoglobulins_complement | % | %×1 |  |  | Combined beta fraction (beta-1 + beta-2) where the lab does not split it. |
| Electrophoresis comment | `spep_comment` | immunoglobulins_complement |  |  |  |  |  |
| Protein electrophoresis interpretation | `spep_comment` | immunoglobulins_complement |  |  |  |  |  |
| Serum protein electrophoresis comment | `spep_comment` | immunoglobulins_complement |  |  |  |  |  |
| Gamma globulin | `spep_gamma` | immunoglobulins_complement | g/L | g/L×1 |  |  |  |
| Gamma globulins (absolute) | `spep_gamma` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Gamma globulins (electrophoresis) (absolute) | `spep_gamma` | immunoglobulins_complement | g/L | g/dL×10 |  |  |  |
| Gamma globulin (%) | `spep_gamma_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Gamma globulins (%) | `spep_gamma_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| Gamma globulins (electrophoresis) (%) | `spep_gamma_pct` | immunoglobulins_complement | % | %×1 |  |  |  |
| C-reactive protein | `crp` | inflammation | mg/L | mg/L×1; mg/dL×10 |  |  | hs-CRP and standard CRP mapped together (same analyte, mg/L); the assay is noted per result. |
| C-reactive protein (high sensitivity) | `crp` | inflammation | mg/L | mg/L×1; mg/dL×10 |  |  | hs-CRP and standard CRP mapped together (same analyte, mg/L); the assay is noted per result. |
| C-reactive protein (quantitative) | `crp` | inflammation | mg/L | mg/L×1 |  |  | hs-CRP and standard CRP mapped together (same analyte, mg/L); the assay is noted per result. |
| Erythrocyte sedimentation rate (1st hour) | `esr` | inflammation | mm/h | mm×1; mm/h×1 |  | 30341-2 | 'mm' is the 1st-hour reading (= mm/h). Automated (Alifax, capillary photometry) methods are calibrated to Westergren. |
| Erythrocyte sedimentation rate (ESR) | `esr` | inflammation | mm/h | mm/h×1; mm×1 |  | 30341-2 | 'mm' is the 1st-hour reading (= mm/h). Automated (Alifax, capillary photometry) methods are calibrated to Westergren. |
| Erythrocyte sedimentation rate (ESR), 1st hour | `esr` | inflammation | mm/h | mm×1 |  | 30341-2 | 'mm' is the 1st-hour reading (= mm/h). Automated (Alifax, capillary photometry) methods are calibrated to Westergren. |
| Erythrocyte sedimentation rate (2nd hour) | `esr_2h` | inflammation | mm | mm×1 |  |  |  |
| Erythrocyte sedimentation rate (ESR), 2nd hour | `esr_2h` | inflammation | mm | mm×1 |  |  |  |
| ESR Katz index | `esr_katz` | inflammation | index | ∅×1 |  |  |  |
| Katz index (ESR) | `esr_katz` | inflammation | index | ∅×1 |  |  |  |
| Haptoglobin | `haptoglobin` | inflammation | g/L | mg/dL×0.01 |  | 4542-7 |  |
| Alpha-1 acid glycoprotein (orosomucoid) | `orosomucoid` | inflammation | g/L | mg/dL×0.01 |  |  |  |
| Alpha-1-acid glycoprotein (orosomucoid) | `orosomucoid` | inflammation | g/L | mg/dL×0.01 |  |  |  |
| Procalcitonin | `procalcitonin` | inflammation | µg/L | ng/mL×1 |  | 33959-8 |  |
| Ferritin | `ferritin` | iron | µg/L | ng/mL×1 |  | 2276-4 |  |
| Iron | `iron` | iron | µmol/L | µg/dL×0.1791; µmol/L×1 |  | 14798-3 |  |
| Soluble transferrin receptor | `stfr` | iron |  |  | yes |  | sTfR assays are not standardised; values are method-specific. Units kept as printed (assay-specific, not converted): mg/L. |
| Total iron-binding capacity (TIBC) | `tibc` | iron | µmol/L | µg/dL×0.1791; µmol/L×1 |  |  |  |
| Transferrin | `transferrin` | iron | g/L | mg/dL×0.01 |  | 3034-6 |  |
| Transferrin saturation | `transferrin_saturation` | iron | % | %×1 |  | 2502-3 |  |
| Unsaturated iron-binding capacity (UIBC) | `uibc` | iron | µmol/L | µg/dL×0.1791 |  |  |  |
| Apolipoprotein A1 | `apoa1` | lipids | g/L | g/L×1 |  |  |  |
| Apolipoprotein B | `apob` | lipids | g/L | mg/dL×0.01; g/L×1 |  |  |  |
| HDL cholesterol | `hdl_cholesterol` | lipids | mmol/L | mg/dL×0.02586; mmol/L×1 |  | 14646-4 |  |
| LDL cholesterol | `ldl_cholesterol` | lipids | mmol/L | mg/dL×0.02586; mmol/L×1 |  |  | Calculated (Friedewald, Sampson-NIH) and direct LDL-C mapped together; the method is in the test name/result. |
| LDL cholesterol (calculated) | `ldl_cholesterol` | lipids | mmol/L | mg/dL×0.02586; mmol/L×1 |  |  | Calculated (Friedewald, Sampson-NIH) and direct LDL-C mapped together; the method is in the test name/result. |
| LDL cholesterol (calculated, Sampson-NIH) | `ldl_cholesterol` | lipids | mmol/L | mg/dL×0.02586 |  |  | Calculated (Friedewald, Sampson-NIH) and direct LDL-C mapped together; the method is in the test name/result. |
| LDL cholesterol (direct) | `ldl_cholesterol` | lipids | mmol/L | mg/dL×0.02586 |  |  | Calculated (Friedewald, Sampson-NIH) and direct LDL-C mapped together; the method is in the test name/result. |
| LDL cholesterol/HDL cholesterol ratio | `ldl_hdl_ratio` | lipids | ratio | ∅×1 |  |  |  |
| LDL/HDL ratio | `ldl_hdl_ratio` | lipids | ratio | ∅×1 |  |  |  |
| Lipoprotein(a) | `lpa` | lipids |  |  | yes |  | mg/dL (mass) and nmol/L (particle number) are not interconvertible without assay-specific calibration. Units kept as printed (assay-specific, not converted): mg/dL, nmol/L. |
| Non-HDL cholesterol | `non_hdl_cholesterol` | lipids | mmol/L | mg/dL×0.02586; mmol/L×1 |  |  |  |
| Total cholesterol/HDL cholesterol ratio | `tc_hdl_ratio` | lipids | ratio | ∅×1 |  |  |  |
| Total cholesterol/HDL cholesterol ratio (Castelli index) | `tc_hdl_ratio` | lipids | ratio | ∅×1 |  |  |  |
| Total cholesterol/HDL ratio | `tc_hdl_ratio` | lipids | ratio | ∅×1 |  |  |  |
| Cholesterol (total) | `total_cholesterol` | lipids | mmol/L | mg/dL×0.02586 |  | 14647-2 |  |
| Total cholesterol | `total_cholesterol` | lipids | mmol/L | mg/dL×0.02586; mmol/L×1 |  | 14647-2 |  |
| Triglycerides | `triglycerides` | lipids | mmol/L | mg/dL×0.01129; mmol/L×1 |  | 14927-8 |  |
| VLDL cholesterol | `vldl_cholesterol` | lipids | mmol/L | mg/dL×0.02586 |  |  |  |
| Albumin/globulin ratio | `ag_ratio` | liver | ratio | ∅×1 |  |  |  |
| Albumin | `albumin` | liver | g/L | g/dL×10; g/L×1 |  | 1751-7 |  |
| Alkaline phosphatase | `alp` | liver | U/L | U/L×1; U/L at 37 °C×1; IU/L×1 |  | 6768-6 |  |
| Alkaline phosphatase (ALP) | `alp` | liver | U/L | U/L×1; U/L at 37 °C×1 |  | 6768-6 |  |
| ALT | `alt` | liver | U/L | U/L×1 |  | 1742-6 |  |
| Alanine aminotransferase (ALT) | `alt` | liver | U/L | U/L×1; U/L at 37 °C×1; IU/L×1 |  | 1742-6 |  |
| AST | `ast` | liver | U/L | U/L×1 |  | 1920-8 |  |
| Aspartate aminotransferase (AST) | `ast` | liver | U/L | U/L×1; U/L at 37 °C×1; IU/L×1 |  | 1920-8 |  |
| Bilirubin (direct) | `bilirubin_direct` | liver | µmol/L | mg/dL×17.1; µmol/L×1 |  | 14629-0 |  |
| Direct bilirubin | `bilirubin_direct` | liver | µmol/L | mg/dL×17.1 |  | 14629-0 |  |
| Bilirubin (indirect) | `bilirubin_indirect` | liver | µmol/L | mg/dL×17.1; µmol/L×1 |  |  |  |
| Bilirubin (total) | `bilirubin_total` | liver | µmol/L | mg/dL×17.1; µmol/L×1 |  | 14631-6 |  |
| Total bilirubin | `bilirubin_total` | liver | µmol/L | mg/dL×17.1; µmol/L×1 |  | 14631-6 |  |
| Gamma-glutamyl transferase (GGT) | `ggt` | liver | U/L | U/L×1; U/L at 37 °C×1; IU/L×1 |  | 2324-2 |  |
| Lactate dehydrogenase (LDH) | `ldh` | liver | U/L | U/L×1; U/L at 37 °C×1; IU/L×1 |  | 2532-0 | LDH methods (L->P vs P->L) give different scales; check reference ranges per lab. |
| Prealbumin | `prealbumin` | liver | g/L | mg/dL×0.01 |  | 14338-8 |  |
| Prealbumin (transthyretin) | `prealbumin` | liver | g/L | mg/dL×0.01 |  | 14338-8 |  |
| Total protein | `total_protein` | liver | g/L | g/dL×10; g/L×1 |  | 2885-2 |  |
| Total protein (electrophoresis panel) | `total_protein` | liver | g/L | g/L×1 |  | 2885-2 |  |
| Haemoglobin A1c (HbA1c, IFCC) | `hba1c_ifcc` | metabolic | mmol/mol | mmol/mol Hb×1 |  | 59261-8 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Haemoglobin A1c (IFCC) | `hba1c_ifcc` | metabolic | mmol/mol | mmol/mol Hb×1 |  | 59261-8 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Hemoglobin A1c (HbA1c, IFCC) | `hba1c_ifcc` | metabolic | mmol/mol | mmol/mol×1 |  | 59261-8 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Hemoglobin A1c (IFCC) | `hba1c_ifcc` | metabolic | mmol/mol | mmol/mol×1; mmol/mol Hb×1 |  | 59261-8 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Haemoglobin A1c | `hba1c_ngsp` | metabolic | % | %×1 |  | 4548-4 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Haemoglobin A1c (HbA1c, NGSP) | `hba1c_ngsp` | metabolic | % | %×1 |  | 4548-4 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Haemoglobin A1c (NGSP) | `hba1c_ngsp` | metabolic | % | %×1 |  | 4548-4 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Hemoglobin A1c | `hba1c_ngsp` | metabolic | % | %×1 |  | 4548-4 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Hemoglobin A1c (DCCT/NGSP) | `hba1c_ngsp` | metabolic | % | %×1 |  | 4548-4 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Hemoglobin A1c (HbA1c) | `hba1c_ngsp` | metabolic | % | %×1 |  | 4548-4 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| Hemoglobin A1c (NGSP) | `hba1c_ngsp` | metabolic | % | %×1 |  | 4548-4 | NGSP % and IFCC mmol/mol are separate IDs (non-proportional relation: IFCC = 10.929 x (NGSP - 2.15)); labs often print both for one sample. |
| HOMA-IR | `homa_ir` | metabolic | index | ∅×1 |  |  | Dimensionless index; one Synlab row printed with unit '%' (implausible), not converted. |
| Insulin | `insulin` | metabolic | mIU/L | µU/mL×1; mcU/mL×1; µIU/mL×1; mU/L×1 |  | 20448-7 | µU/mL = µIU/mL = mU/L; not converted to pmol/L. |
| Triglyceride-glucose (TyG) index | `tyg_index` | metabolic | index | ∅×1 |  |  |  |
| Angiotensin-converting enzyme (ACE) | `ace` | other |  |  | yes |  | ACE activity units depend on the substrate/method; not comparable across labs. Units kept as printed (assay-specific, not converted): U/L. |
| Aldolase | `aldolase` | other | U/L | U/L×1 |  |  |  |
| Amylase | `amylase` | other | U/L | U/L×1 |  | 1798-8 |  |
| Beta-2 microglobulin | `beta2_microglobulin` | other | mg/L | mg/L×1 |  |  |  |
| Blood culture | `blood_culture` | other |  |  |  |  | Microbiology culture result. |
| Radiation dose (effective) | `ct_radiation_dose` | other | mSv | mSv×1 |  |  | Imaging exposure, not a patient measurement. |
| Left extensor digitorum communis: mean MUP amplitude (all MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_amplitude_all_mups` | other | µV | µV×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP amplitude (simple MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_amplitude_simple_mups` | other | µV | µV×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP area (all MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_area_all_mups` | other | µVms | µVms×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP area (simple MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_area_simple_mups` | other | µVms | µVms×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP duration (all MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_duration_all_mups` | other | ms | ms×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP duration (simple MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_duration_simple_mups` | other | ms | ms×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP firing rate (all MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_firing_rate_all_mups` | other | Hz | Hz×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP firing rate (simple MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_firing_rate_simple_mups` | other | Hz | Hz×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP phases (all MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_phases_all_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left extensor digitorum communis: mean MUP phases (simple MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_phases_simple_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left extensor digitorum communis: mean MUP spike duration (all MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_spike_duration_all_mups` | other | ms | ms×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP spike duration (simple MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_spike_duration_simple_mups` | other | ms | ms×1 |  |  | Needle EMG value (single study). |
| Left extensor digitorum communis: mean MUP thickness (all MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_thickness_all_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left extensor digitorum communis: mean MUP thickness (simple MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_thickness_simple_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left extensor digitorum communis: mean MUP turns (all MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_turns_all_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left extensor digitorum communis: mean MUP turns (simple MUPs) | `emg_left_extensor_digitorum_communis_mean_mup_turns_simple_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left extensor digitorum communis: number of MUPs analysed | `emg_left_extensor_digitorum_communis_number_of_mups_analysed` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left extensor digitorum communis: polyphasic MUPs | `emg_left_extensor_digitorum_communis_polyphasic_mups` | other | % | %×1 |  |  | Needle EMG value (single study). |
| Left median motor (APB): conduction velocity, wrist–elbow | `emg_left_median_motor_apb_conduction_velocity_wrist_elbow` | other | m/s | m/s×1 |  |  | Nerve conduction study value (single study). |
| Left median motor (APB), elbow stimulation: amplitude | `emg_left_median_motor_apb_elbow_stimulation_amplitude` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left median motor (APB), elbow stimulation: amplitude (peak-peak) | `emg_left_median_motor_apb_elbow_stimulation_amplitude_peak_peak` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left median motor (APB), elbow stimulation: latency | `emg_left_median_motor_apb_elbow_stimulation_latency` | other | ms | ms×1 |  |  | Nerve conduction study value (single study). |
| Left median motor (APB), wrist stimulation: amplitude | `emg_left_median_motor_apb_wrist_stimulation_amplitude` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left median motor (APB), wrist stimulation: amplitude (peak-peak) | `emg_left_median_motor_apb_wrist_stimulation_amplitude_peak_peak` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left median motor (APB), wrist stimulation: latency | `emg_left_median_motor_apb_wrist_stimulation_latency` | other | ms | ms×1 |  |  | Nerve conduction study value (single study). |
| Left median sensory (wrist–digit III): amplitude (initial-peak) | `emg_left_median_sensory_wrist_digit_iii_amplitude_initial_peak` | other | µV | µV×1 |  |  | Nerve conduction study value (single study). |
| Left median sensory (wrist–digit III): amplitude (peak-peak) | `emg_left_median_sensory_wrist_digit_iii_amplitude_peak_peak` | other | µV | µV×1 |  |  | Nerve conduction study value (single study). |
| Left median sensory (wrist–digit III): conduction velocity | `emg_left_median_sensory_wrist_digit_iii_conduction_velocity` | other | m/s | m/s×1 |  |  | Nerve conduction study value (single study). |
| Left median sensory (wrist–digit III): onset latency | `emg_left_median_sensory_wrist_digit_iii_onset_latency` | other | ms | ms×1 |  |  | Nerve conduction study value (single study). |
| Left median sensory (wrist–digit III): peak latency | `emg_left_median_sensory_wrist_digit_iii_peak_latency` | other | ms | ms×1 |  |  | Nerve conduction study value (single study). |
| Left triceps brachii: mean MUP amplitude (all MUPs) | `emg_left_triceps_brachii_mean_mup_amplitude_all_mups` | other | µV | µV×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP amplitude (simple MUPs) | `emg_left_triceps_brachii_mean_mup_amplitude_simple_mups` | other | µV | µV×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP area (all MUPs) | `emg_left_triceps_brachii_mean_mup_area_all_mups` | other | µVms | µVms×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP area (simple MUPs) | `emg_left_triceps_brachii_mean_mup_area_simple_mups` | other | µVms | µVms×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP duration (all MUPs) | `emg_left_triceps_brachii_mean_mup_duration_all_mups` | other | ms | ms×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP duration (simple MUPs) | `emg_left_triceps_brachii_mean_mup_duration_simple_mups` | other | ms | ms×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP firing rate (all MUPs) | `emg_left_triceps_brachii_mean_mup_firing_rate_all_mups` | other | Hz | Hz×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP firing rate (simple MUPs) | `emg_left_triceps_brachii_mean_mup_firing_rate_simple_mups` | other | Hz | Hz×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP phases (all MUPs) | `emg_left_triceps_brachii_mean_mup_phases_all_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left triceps brachii: mean MUP phases (simple MUPs) | `emg_left_triceps_brachii_mean_mup_phases_simple_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left triceps brachii: mean MUP spike duration (all MUPs) | `emg_left_triceps_brachii_mean_mup_spike_duration_all_mups` | other | ms | ms×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP spike duration (simple MUPs) | `emg_left_triceps_brachii_mean_mup_spike_duration_simple_mups` | other | ms | ms×1 |  |  | Needle EMG value (single study). |
| Left triceps brachii: mean MUP thickness (all MUPs) | `emg_left_triceps_brachii_mean_mup_thickness_all_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left triceps brachii: mean MUP thickness (simple MUPs) | `emg_left_triceps_brachii_mean_mup_thickness_simple_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left triceps brachii: mean MUP turns (all MUPs) | `emg_left_triceps_brachii_mean_mup_turns_all_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left triceps brachii: mean MUP turns (simple MUPs) | `emg_left_triceps_brachii_mean_mup_turns_simple_mups` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left triceps brachii: number of MUPs analysed | `emg_left_triceps_brachii_number_of_mups_analysed` | other | count | ∅×1 |  |  | Needle EMG value (single study). Dimensionless/count (no unit printed). |
| Left triceps brachii: polyphasic MUPs | `emg_left_triceps_brachii_polyphasic_mups` | other | % | %×1 |  |  | Needle EMG value (single study). |
| Left ulnar motor (FDI), above-elbow stimulation: amplitude | `emg_left_ulnar_motor_fdi_above_elbow_stimulation_amplitude` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI), above-elbow stimulation: amplitude (peak-peak) | `emg_left_ulnar_motor_fdi_above_elbow_stimulation_amplitude_peak_peak` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI), above-elbow stimulation: latency | `emg_left_ulnar_motor_fdi_above_elbow_stimulation_latency` | other | ms | ms×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI), below-elbow stimulation: amplitude | `emg_left_ulnar_motor_fdi_below_elbow_stimulation_amplitude` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI), below-elbow stimulation: amplitude (peak-peak) | `emg_left_ulnar_motor_fdi_below_elbow_stimulation_amplitude_peak_peak` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI), below-elbow stimulation: latency | `emg_left_ulnar_motor_fdi_below_elbow_stimulation_latency` | other | ms | ms×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI): conduction velocity, across elbow | `emg_left_ulnar_motor_fdi_conduction_velocity_across_elbow` | other | m/s | m/s×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI): conduction velocity, below elbow–wrist | `emg_left_ulnar_motor_fdi_conduction_velocity_below_elbow_wrist` | other | m/s | m/s×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI), wrist stimulation: amplitude | `emg_left_ulnar_motor_fdi_wrist_stimulation_amplitude` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI), wrist stimulation: amplitude (peak-peak) | `emg_left_ulnar_motor_fdi_wrist_stimulation_amplitude_peak_peak` | other | mV | mV×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar motor (FDI), wrist stimulation: latency | `emg_left_ulnar_motor_fdi_wrist_stimulation_latency` | other | ms | ms×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar sensory (wrist–digit V): amplitude (initial-peak) | `emg_left_ulnar_sensory_wrist_digit_v_amplitude_initial_peak` | other | µV | µV×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar sensory (wrist–digit V): amplitude (peak-peak) | `emg_left_ulnar_sensory_wrist_digit_v_amplitude_peak_peak` | other | µV | µV×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar sensory (wrist–digit V): conduction velocity | `emg_left_ulnar_sensory_wrist_digit_v_conduction_velocity` | other | m/s | m/s×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar sensory (wrist–digit V): onset latency | `emg_left_ulnar_sensory_wrist_digit_v_onset_latency` | other | ms | ms×1 |  |  | Nerve conduction study value (single study). |
| Left ulnar sensory (wrist–digit V): peak latency | `emg_left_ulnar_sensory_wrist_digit_v_peak_latency` | other | ms | ms×1 |  |  | Nerve conduction study value (single study). |
| Haemolysis index | `hemolysis_index` | other |  |  | yes |  | Analyser sample-quality index, not a patient analyte; scale is analyser-specific. |
| Hemolysis index | `hemolysis_index` | other |  |  | yes |  | Analyser sample-quality index, not a patient analyte; scale is analyser-specific. |
| Hours since last meal | `hours_since_meal` | other | hr | hr×1 |  |  | Pre-analytical information, not a measurement. |
| Icteric index | `icterus_index` | other |  |  | yes |  | Analyser sample-quality index, not a patient analyte; scale is analyser-specific. Units kept as printed (assay-specific, not converted): mg/dL. |
| Icterus index | `icterus_index` | other |  |  | yes |  | Analyser sample-quality index, not a patient analyte; scale is analyser-specific. Units kept as printed (assay-specific, not converted): mg/dL. |
| Lipase | `lipase` | other | U/L | U/L×1 |  | 3040-3 |  |
| Lipemia index | `lipemia_index` | other |  |  | yes |  | Analyser sample-quality index, not a patient analyte; scale is analyser-specific. |
| Neurofilament light chain (NfL) | `nfl` | other | pg/mL | pg/mL×1 |  |  |  |
| Apnea-hypopnea index (AHI) | `sleep_apnea_hypopnea_index_ahi` | other | /h | /h×1 |  |  | Polysomnography/sleep-clinic value. |
| Central apneas (count) | `sleep_central_apneas_count` | other | count | ∅×1 |  |  | Polysomnography/sleep-clinic value. Count/score (no unit printed). |
| Complete REM-NREM cycles | `sleep_complete_rem_nrem_cycles` | other | count | ∅×1 |  |  | Polysomnography/sleep-clinic value. Count/score (no unit printed). |
| CPAP starting pressure (Hoffstein formula) | `sleep_cpap_starting_pressure_hoffstein_formula` | other | cm H2O | cm H2O×1 |  |  | Polysomnography/sleep-clinic value. |
| Cyclic alternating pattern (CAP) | `sleep_cyclic_alternating_pattern_cap` | other | % of study | % of study×1 |  |  | Polysomnography/sleep-clinic value. |
| Epworth Sleepiness Scale | `sleep_epworth_sleepiness_scale` | other | score | ∅×1 |  |  | Polysomnography/sleep-clinic value. Count/score (no unit printed). |
| Hypopneas (count) | `sleep_hypopneas_count` | other | count | ∅×1 |  |  | Polysomnography/sleep-clinic value. Count/score (no unit printed). |
| Minimum SpO2 | `sleep_minimum_spo2` | other | % | %×1 |  |  | Polysomnography/sleep-clinic value. |
| Mixed apneas (count) | `sleep_mixed_apneas_count` | other | count | ∅×1 |  |  | Polysomnography/sleep-clinic value. Count/score (no unit printed). |
| Obstructive apneas (count) | `sleep_obstructive_apneas_count` | other | count | ∅×1 |  |  | Polysomnography/sleep-clinic value. Count/score (no unit printed). |
| Oxygen desaturation index (ODI) | `sleep_oxygen_desaturation_index_odi` | other | /h | /h×1 |  |  | Polysomnography/sleep-clinic value. |
| REM sleep (%) | `sleep_rem_sleep` | other | % | %×1 |  |  | Polysomnography/sleep-clinic value. |
| Sleep efficiency | `sleep_sleep_efficiency` | other | % | %×1 |  |  | Polysomnography/sleep-clinic value. |
| Sleep latency | `sleep_sleep_latency` | other | min | min×1 |  |  | Polysomnography/sleep-clinic value. |
| Sleep stage N1 (%) | `sleep_sleep_stage_n1` | other | % | %×1 |  |  | Polysomnography/sleep-clinic value. |
| Sleep stage N2 (%) | `sleep_sleep_stage_n2` | other | % | %×1 |  |  | Polysomnography/sleep-clinic value. |
| Sleep stage N3 (slow-wave sleep) (%) | `sleep_sleep_stage_n3_slow_wave_sleep` | other | % | %×1 |  |  | Polysomnography/sleep-clinic value. |
| SpO2 at start of study | `sleep_spo2_at_start_of_study` | other | % | %×1 |  |  | Polysomnography/sleep-clinic value. |
| Time with SpO2 below 88% | `sleep_time_with_spo2_below_88` | other | min | min×1 |  |  | Polysomnography/sleep-clinic value. |
| Time with SpO2 below 90% (T90) | `sleep_time_with_spo2_below_90_t90` | other | % of time | % of time×1 |  |  | Polysomnography/sleep-clinic value. |
| Total sleep time | `sleep_total_sleep_time` | other | min | min×1 |  |  | Polysomnography/sleep-clinic value. |
| Anaplasma phagocytophilum IgG | `anaplasma_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. |
| Babesia divergens IgG | `babesia_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. |
| Bartonella henselae IgG | `bartonella_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. |
| Borrelia burgdorferi antibodies (IgG + IgM) | `borrelia_ab` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot (conclusion) | `borrelia_blot_igg` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band LBa | `borrelia_blot_igg_lba` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band LBb | `borrelia_blot_igg_lbb` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band OspC (p25) | `borrelia_blot_igg_ospc_p25` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band p18 | `borrelia_blot_igg_p18` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band p19 | `borrelia_blot_igg_p19` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band p20 | `borrelia_blot_igg_p20` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band p21 | `borrelia_blot_igg_p21` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band p39 (BmpA) | `borrelia_blot_igg_p39_bmpa` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band p58 | `borrelia_blot_igg_p58` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band p83 | `borrelia_blot_igg_p83` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band VIsE Ba | `borrelia_blot_igg_vise_ba` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band VIsE Bb | `borrelia_blot_igg_vise_bb` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgG immunoblot band VIsE Bg | `borrelia_blot_igg_vise_bg` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgM immunoblot (conclusion) | `borrelia_blot_igm` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgM immunoblot band OspC Ba | `borrelia_blot_igm_ospc_ba` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgM immunoblot band OspC Bb | `borrelia_blot_igm_ospc_bb` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgM immunoblot band OspC Bg | `borrelia_blot_igm_ospc_bg` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgM immunoblot band p39 | `borrelia_blot_igm_p39` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia IgM immunoblot band VisE Bb | `borrelia_blot_igm_vise_bb` | other_serology |  |  |  |  | Qualitative result. |
| Borrelia burgdorferi IgG | `borrelia_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): AU/mL. |
| Borrelia burgdorferi IgG (Lyme disease) | `borrelia_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): AU/mL. |
| Borrelia burgdorferi IgM | `borrelia_igm` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): AU/mL. |
| Borrelia burgdorferi IgM (Lyme disease) | `borrelia_igm` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Chlamydia trachomatis IgA antibodies | `chlamydia_tr_iga` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Chlamydia trachomatis IgG antibodies | `chlamydia_tr_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): AU/mL. |
| Chlamydia trachomatis IgM antibodies | `chlamydia_tr_igm` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. |
| Coxiella burnetii phase I IgG | `coxiella_ph1_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. |
| Coxiella burnetii phase II IgG | `coxiella_ph2_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. |
| Tuberculin skin test (Mantoux) | `mantoux` | other_serology | mm | ∅×1 |  |  | Induration in mm (unit not printed). |
| Rickettsia conorii IgG | `rickettsia_conorii_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. |
| Rickettsia conorii IgG antibodies (Mediterranean spotted fever) | `rickettsia_conorii_igg` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Rickettsia conorii IgM antibodies (Mediterranean spotted fever) | `rickettsia_conorii_igm` | other_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Treponema pallidum antibodies | `treponema_ab` | other_serology |  |  |  |  | Qualitative result. |
| Treponema pallidum antibodies (EIA) | `treponema_ab` | other_serology |  |  |  |  | Qualitative result. |
| Treponema pallidum antibodies (treponemal test) | `treponema_ab` | other_serology |  |  |  |  | Qualitative result. |
| Treponema pallidum antibody (EIA) | `treponema_ab` | other_serology |  |  |  |  | Qualitative result. |
| Treponema pallidum, RPR (non-treponemal) | `treponema_rpr` | other_serology |  |  |  |  | Qualitative result. |
| Faecal calprotectin | `fecal_calprotectin` | stool | µg/g | µg/g×1 |  |  |  |
| Faecal occult blood (sample 1) | `fecal_occult_blood` | stool | ng/mL | ng/mL×1 |  |  | FIT result in ng Hb/mL buffer (device-specific); samples 1-3 of one collection series share this ID. |
| Faecal occult blood (sample 2) | `fecal_occult_blood` | stool | ng/mL | ng/mL×1 |  |  | FIT result in ng Hb/mL buffer (device-specific); samples 1-3 of one collection series share this ID. |
| Faecal occult blood (sample 3) | `fecal_occult_blood` | stool | ng/mL | ng/mL×1 |  |  | FIT result in ng Hb/mL buffer (device-specific); samples 1-3 of one collection series share this ID. |
| Thyroglobulin antibodies (anti-Tg) | `anti_tg` | thyroid |  |  | yes |  | Anti-Tg immunoassays are not harmonised. Units kept as printed (assay-specific, not converted): IU/mL. |
| Thyroid peroxidase antibodies (anti-TPO) | `anti_tpo` | thyroid |  |  | yes |  | Anti-TPO immunoassays have different calibrations/cut-offs despite IU units (kIU/L = IU/mL). Units kept as printed (assay-specific, not converted): kIU/L, IU/mL. |
| Free T3 | `free_t3` | thyroid | pmol/L | pg/mL×1.536 |  | 14928-6 |  |
| Free triiodothyronine (free T3) | `free_t3` | thyroid | pmol/L | pg/mL×1.536 |  | 14928-6 |  |
| Free T4 | `free_t4` | thyroid | pmol/L | ng/dL×12.87 |  | 14920-3 |  |
| Free thyroxine (free T4) | `free_t4` | thyroid | pmol/L | ng/dL×12.87 |  | 14920-3 |  |
| Reverse T3 | `reverse_t3` | thyroid | nmol/L | ng/mL×1.536 |  |  |  |
| Thyroglobulin | `thyroglobulin` | thyroid | µg/L | ng/mL×1 |  |  |  |
| Total T3 | `total_t3` | thyroid | nmol/L | ng/mL×1.536 |  |  |  |
| Total triiodothyronine (T3) | `total_t3` | thyroid | nmol/L | µg/L×1.536; ng/mL×1.536 |  |  |  |
| Triiodothyronine (T3, total) | `total_t3` | thyroid | nmol/L | ng/mL×1.536 |  |  |  |
| Total T4 | `total_t4` | thyroid | nmol/L | µg/dL×12.87 |  | 3026-2 |  |
| TSH | `tsh` | thyroid | mIU/L | µIU/mL×1; µU/mL×1 |  | 3016-3 |  |
| Thyroid-stimulating hormone (TSH) | `tsh` | thyroid | mIU/L | µIU/mL×1; mU/L×1; µU/mL×1; mcU/mL×1 |  | 3016-3 |  |
| Alpha-fetoprotein (AFP) | `afp` | tumor_markers | µg/L | ng/mL×1 |  |  |  |
| CA 19-9 | `ca19_9` | tumor_markers | U/mL | U/mL×1 |  |  | CA 19-9 values are assay-dependent; compare within one lab. |
| Carcinoembryonic antigen (CEA) | `cea` | tumor_markers | µg/L | µg/L×1; ng/mL×1 |  |  |  |
| Prostate-specific antigen (PSA) | `psa` | tumor_markers | µg/L | ng/mL×1 |  | 2857-1 |  |
| Free PSA | `psa_free` | tumor_markers | µg/L | ng/mL×1 |  |  |  |
| Free/total PSA ratio | `psa_free_total_ratio` | tumor_markers | ratio | ∅×1; %×0.01 |  |  |  |
| Urine albumin/creatinine ratio | `urine_acr` | urine | mg/mmol | mg/g creatinine×0.1131 |  |  |  |
| Urine microalbumin | `urine_albumin` | urine | mg/L | mg/L×1 |  |  |  |
| Urine microalbumin (spot) | `urine_albumin` | urine | mg/L | mg/L×1 |  |  |  |
| Urine appearance | `urine_appearance` | urine |  |  |  |  | Visual inspection. |
| Bilirubin | `urine_bilirubin` | urine |  |  |  |  | Dipstick/qualitative result. |
| Bilirubin (urine) | `urine_bilirubin` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine bilirubin | `urine_bilirubin` | urine |  |  |  |  | Dipstick/qualitative result. |
| Blood (hemoglobin/myoglobin) (urine) | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. |
| Blood (urine) | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. |
| Haemoglobin/myoglobin | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. |
| Red blood cells (urine) | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. Units kept as printed (qualitative, not converted): /µL. |
| Urine blood | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine blood (red blood cells) | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine hemoglobin | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine hemoglobin (blood) | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine red blood cells | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. Units kept as printed (qualitative, not converted): /µL. |
| Urine red blood cells (blood) | `urine_blood` | urine |  |  |  |  | Dipstick/qualitative result. |
| Chloride (urine) | `urine_chloride` | urine | mmol/L | mEq/L×1 |  |  |  |
| Urine chloride (spot) | `urine_chloride` | urine | mmol/L | mmol/L×1 |  |  |  |
| Urine colour | `urine_colour` | urine |  |  |  |  | Visual inspection. |
| Creatinine (urine) | `urine_creatinine` | urine | mmol/L | mg/dL×0.0884 |  |  |  |
| Urine creatinine | `urine_creatinine` | urine | mmol/L | mg/dL×0.0884 |  |  |  |
| Urine culture | `urine_culture` | urine |  |  |  |  | Microbiology culture result. |
| Urine culture (midstream) | `urine_culture` | urine |  |  |  |  | Microbiology culture result. |
| Urine microbiology | `urine_culture` | urine |  |  |  |  | Microbiology culture result. |
| Urine culture: organism identification | `urine_culture_organism` | urine |  |  |  |  | Microbiology culture result. |
| Amphetamines (urine screen) | `urine_drug_amphetamines` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Barbiturates (urine screen) | `urine_drug_barbiturates` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Benzodiazepines (urine screen) | `urine_drug_benzodiazepines` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Cannabis (THC) (urine screen) | `urine_drug_cannabis` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Cocaine (urine screen) | `urine_drug_cocaine` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Ecstasy (MDMA) (urine screen) | `urine_drug_mdma` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Methadone (urine screen) | `urine_drug_methadone` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Methamphetamines (urine screen) | `urine_drug_methamphetamines` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Opiates (urine screen) | `urine_drug_opiates` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Tricyclic antidepressants (urine screen) | `urine_drug_tricyclics` | urine |  |  |  |  | Immunoassay drug screen, qualitative. |
| Glucose (urine) | `urine_glucose` | urine |  |  |  |  | Dipstick/qualitative result. Units kept as printed (qualitative, not converted): mg/dL. |
| Urine glucose | `urine_glucose` | urine |  |  |  |  | Dipstick/qualitative result. Units kept as printed (qualitative, not converted): mg/dL, mmol/L. |
| Urine immunofixation | `urine_immunofixation` | urine |  |  |  |  | Dipstick/qualitative result. |
| Ketones | `urine_ketones` | urine |  |  |  |  | Dipstick/qualitative result. |
| Ketones (urine) | `urine_ketones` | urine |  |  |  |  | Dipstick/qualitative result. Units kept as printed (qualitative, not converted): mg/dL. |
| Urine ketones | `urine_ketones` | urine |  |  |  |  | Dipstick/qualitative result. Units kept as printed (qualitative, not converted): mg/dL. |
| Leukocyte esterase | `urine_leukocyte_esterase` | urine |  |  |  |  | Dipstick/qualitative result. |
| Leukocyte esterase (urine) | `urine_leukocyte_esterase` | urine |  |  |  |  | Dipstick/qualitative result. |
| Leukocytes (urine) | `urine_leukocyte_esterase` | urine |  |  |  |  | Dipstick/qualitative result. Units kept as printed (qualitative, not converted): /µL. |
| Urine leukocyte esterase | `urine_leukocyte_esterase` | urine |  |  |  |  | Dipstick/qualitative result. Units kept as printed (qualitative, not converted): /µL. |
| Urine leukocytes | `urine_leukocyte_esterase` | urine |  |  |  |  | Dipstick/qualitative result. Units kept as printed (qualitative, not converted): /µL. |
| Nitrites | `urine_nitrite` | urine |  |  |  |  | Dipstick/qualitative result. |
| Nitrites (urine) | `urine_nitrite` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine nitrite | `urine_nitrite` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine nitrites | `urine_nitrite` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine osmolality | `urine_osmolality` | urine | mOsm/kg | mosmol×1 |  |  | 'mosmol' as printed is taken as mOsm/kg. |
| Urine osmolality (spot, measured) | `urine_osmolality` | urine | mOsm/kg | mOsm/kg×1 |  |  | 'mosmol' as printed is taken as mOsm/kg. |
| Urine protein/creatinine ratio | `urine_pcr` | urine | mg/mg | ∅×1 |  |  | Unit not printed; reference (<0.3) implies mg/mg (= g/g). |
| Urine pH | `urine_ph` | urine | pH | ∅×1 |  | 5803-2 |  |
| pH | `urine_ph` | urine | pH | ∅×1 |  | 5803-2 |  |
| pH (urine) | `urine_ph` | urine | pH | ∅×1 |  | 5803-2 |  |
| Potassium (urine) | `urine_potassium` | urine | mmol/L | mEq/L×1 |  |  |  |
| Urine potassium (spot) | `urine_potassium` | urine | mmol/L | mmol/L×1 |  |  |  |
| Potassium (urine, 24 h) | `urine_potassium_24h` | urine | mmol/24h | mEq/24h×1 |  |  |  |
| Protein | `urine_protein` | urine | g/L |  |  |  | Quantitative spot/24-h concentrations and dipstick (Negative) results mapped together. |
| Protein (urine) | `urine_protein` | urine | g/L |  |  |  | Quantitative spot/24-h concentrations and dipstick (Negative) results mapped together. |
| Urine protein | `urine_protein` | urine | g/L | mg/dL×0.01; g/L×1 |  |  | Quantitative spot/24-h concentrations and dipstick (Negative) results mapped together. |
| Urine protein (dipstick) | `urine_protein` | urine | g/L |  |  |  | Quantitative spot/24-h concentrations and dipstick (Negative) results mapped together. |
| Urine total protein | `urine_protein` | urine | g/L | mg/L×0.001 |  |  | Quantitative spot/24-h concentrations and dipstick (Negative) results mapped together. |
| Urine total protein (24 h) | `urine_protein_24h` | urine | mg/24h | mg/24h×1 |  |  |  |
| Urine sediment | `urine_sediment` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine sediment (microscopy, 400x) | `urine_sediment` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine sediment microscopy | `urine_sediment` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine sediment bacteria | `urine_sediment_bacteria` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine sediment cells | `urine_sediment_cells` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine sediment crystals | `urine_sediment_crystals` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine sediment red blood cells | `urine_sediment_rbc` | urine |  |  |  |  | Dipstick/qualitative result. |
| Urine sediment white blood cells | `urine_sediment_wbc` | urine |  |  |  |  | Dipstick/qualitative result. |
| Specific gravity | `urine_sg` | urine | SG | ∅×1 |  | 5811-5 | Dimensionless. Sanitas prints unit 'g/L' (implausible for specific gravity; recorded as printed, not converted). One Synlab value is on the x1000 scale (1013 = 1.013). Synlab prints specific gravity ×1000 (e.g. 1013); such values are divided by 1000 for trends. |
| Specific gravity (urine) | `urine_sg` | urine | SG | ∅×1 |  | 5811-5 | Dimensionless. Sanitas prints unit 'g/L' (implausible for specific gravity; recorded as printed, not converted). One Synlab value is on the x1000 scale (1013 = 1.013). Synlab prints specific gravity ×1000 (e.g. 1013); such values are divided by 1000 for trends. |
| Urine specific gravity | `urine_sg` | urine | SG | ∅×1 |  | 5811-5 | Dimensionless. Sanitas prints unit 'g/L' (implausible for specific gravity; recorded as printed, not converted). One Synlab value is on the x1000 scale (1013 = 1.013). Synlab prints specific gravity ×1000 (e.g. 1013); such values are divided by 1000 for trends. |
| Sodium (urine) | `urine_sodium` | urine | mmol/L | mEq/L×1 |  |  |  |
| Urine sodium (spot) | `urine_sodium` | urine | mmol/L | mmol/L×1 |  |  |  |
| Sodium (urine, 24 h) | `urine_sodium_24h` | urine | mmol/24h | mEq/24h×1 |  |  |  |
| Urine urobilinogen | `urine_urobilinogen` | urine | mg/dL | mg/dL×1 |  |  | Semi-quantitative dipstick; many results are Negative/Normal. |
| Urobilinogen | `urine_urobilinogen` | urine | mg/dL |  |  |  | Semi-quantitative dipstick; many results are Negative/Normal. |
| Urobilinogen (urine) | `urine_urobilinogen` | urine | mg/dL | mg/dL×1 |  |  | Semi-quantitative dipstick; many results are Negative/Normal. |
| Urine volume (24 h) | `urine_volume_24h` | urine | mL/24h | mL/24 h×1; mL×1 |  |  | 'mL' rows are the 24-h collection volume (diuresis). |
| Hepatitis B core antibody (anti-HBc) | `anti_hbc` | viral_serology |  |  |  |  | Qualitative result. Units kept as printed (qualitative, not converted): S/CO. |
| Hepatitis B core antibody, total (IgG+IgM) | `anti_hbc` | viral_serology |  |  |  |  | Qualitative result. |
| Hepatitis B core antibody (anti-HBc, IgG) | `anti_hbc_igg` | viral_serology |  |  |  |  | Qualitative result. |
| Hepatitis B surface antibody (anti-HBs) | `anti_hbs` | viral_serology | mIU/mL | mIU/mL×1; mU/mL×1; IU/L×1 |  |  | Quantified against the WHO anti-HBs standard (mIU/mL = mU/mL = IU/L); 10 mIU/mL is the common protective threshold. |
| Hepatitis B surface antibody (anti-HBs, IgG) | `anti_hbs` | viral_serology | mIU/mL | mIU/mL×1 |  |  | Quantified against the WHO anti-HBs standard (mIU/mL = mU/mL = IU/L); 10 mIU/mL is the common protective threshold. |
| Cytomegalovirus IgG | `cmv_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL, AU/mL, U/mL. |
| Cytomegalovirus IgG antibodies | `cmv_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): AU/mL. |
| Cytomegalovirus IgM | `cmv_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index, U/mL, IU/mL. |
| Cytomegalovirus IgM antibodies | `cmv_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Coxsackie A9 virus IgG | `coxsackie_a9_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): titre. |
| Coxsackie A9 virus IgM | `coxsackie_a9_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): titre. |
| Coxsackie B1-6 virus IgG | `coxsackie_b_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): titre. |
| Coxsackie B1-6 virus IgM | `coxsackie_b_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): titre. |
| Epstein-Barr virus early antigen (EA) IgG | `ebv_ea_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL. |
| Epstein-Barr virus early antigen IgG | `ebv_ea_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL, U/mL. |
| Epstein-Barr virus EBNA IgG | `ebv_ebna_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL, U/mL. |
| Epstein-Barr virus nuclear antigen (EBNA) IgG | `ebv_ebna_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL. |
| Epstein-Barr virus nuclear antigen IgG (EBNA IgG) | `ebv_ebna_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL, index. |
| Epstein-Barr virus VCA IgG | `ebv_vca_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL, S/CO, U/mL. |
| Epstein-Barr virus VCA IgM | `ebv_vca_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL, S/CO, U/mL. |
| Hepatitis B surface antigen (HBsAg) | `hbsag` | viral_serology |  |  |  |  | Screening result; S/CO index printed by some labs, interpreted qualitatively. Units kept as printed (qualitative, not converted): S/CO. |
| Hepatitis C antibody | `hcv_ab` | viral_serology |  |  |  |  | Qualitative result. Units kept as printed (qualitative, not converted): S/CO. |
| Hepatitis C virus antibodies | `hcv_ab` | viral_serology |  |  |  |  | Qualitative result. |
| Hepatitis C virus antibody | `hcv_ab` | viral_serology |  |  |  |  | Qualitative result. |
| Hepatitis C virus antibody (IgG) | `hcv_ab` | viral_serology |  |  |  |  | Qualitative result. |
| Human herpesvirus 6 (HHV-6) DNA PCR (qualitative) | `hhv6_dna` | viral_serology |  |  |  |  | Qualitative result. |
| Human herpesvirus 6 (HHV-6) IgG | `hhv6_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. |
| Human herpesvirus 7 (HHV-7) IgG | `hhv7_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. |
| HIV-1 RNA (viral load) | `hiv1_rna` | viral_serology | copies/mL | copies/mL×1 |  |  |  |
| HIV antibodies (IgG) | `hiv_ag_ab` | viral_serology |  |  |  |  | HIV screening immunoassays (antibody-only or combined Ag/Ab) mapped together as a qualitative screen. |
| HIV-1/2 antibodies and p24 antigen (screen) | `hiv_ag_ab` | viral_serology |  |  |  |  | HIV screening immunoassays (antibody-only or combined Ag/Ab) mapped together as a qualitative screen. |
| HIV-1/2 antibody and p24 antigen | `hiv_ag_ab` | viral_serology |  |  |  |  | HIV screening immunoassays (antibody-only or combined Ag/Ab) mapped together as a qualitative screen. Units kept as printed (qualitative, not converted): S/CO. |
| HIV-1/2 screen (EIA) | `hiv_ag_ab` | viral_serology |  |  |  |  | HIV screening immunoassays (antibody-only or combined Ag/Ab) mapped together as a qualitative screen. |
| Herpes simplex virus 1 IgG | `hsv1_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL, U/mL. |
| Herpes simplex virus type 1 IgG | `hsv1_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL. |
| Herpes simplex virus 1 IgM | `hsv1_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): U/mL, IU/mL. |
| Herpes simplex virus 2 IgG | `hsv2_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL, U/mL. |
| Herpes simplex virus type 2 IgG | `hsv2_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL. |
| Herpes simplex virus 2 IgM | `hsv2_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): U/mL, IU/mL. |
| Mumps IgG | `mumps_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): AU/mL. |
| Mumps IgM | `mumps_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Parvovirus B19 IgG | `parvo_b19_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): IU/mL, index, U/mL. |
| Parvovirus B19 IgG antibodies | `parvo_b19_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Parvovirus B19 IgM | `parvo_b19_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Parvovirus B19 IgM antibodies | `parvo_b19_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Varicella zoster virus IgG | `vzv_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): mIU/mL. |
| Varicella-zoster virus IgG | `vzv_igg` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): mIU/mL. |
| Varicella-zoster virus IgM | `vzv_igm` | viral_serology |  |  | yes |  | Antibody assays differ in calibration and units (IU/mL, U/mL, AU/mL, index, S/CO, titre); not converted across assays. Units kept as printed (assay-specific, not converted): index. |
| Blood pressure | `blood_pressure` | vital_signs |  |  |  |  | Printed as 'systolic/diastolic' text (e.g. 121/91 mmHg); see systolic_bp / diastolic_bp for numeric values. Units kept as printed (qualitative, not converted): mmHg. |
| Body temperature | `body_temperature` | vital_signs | °C | °C×1 |  | 8310-5 |  |
| Body temperature (tympanic) | `body_temperature` | vital_signs | °C | °C×1 |  | 8310-5 |  |
| Diastolic blood pressure | `diastolic_bp` | vital_signs | mmHg | mmHg×1 |  | 8462-4 |  |
| Heart rate | `heart_rate` | vital_signs | beats/min | beats/min×1; bpm×1 |  | 8867-4 |  |
| Oxygen saturation (SpO2) | `spo2` | vital_signs | % | %×1 |  |  |  |
| Systolic blood pressure | `systolic_bp` | vital_signs | mmHg | mmHg×1 |  | 8480-6 |  |
| Copper | `copper` | vitamins | µmol/L | µg/dL×0.1574 |  |  |  |
| Folate | `folate` | vitamins | nmol/L | ng/mL×2.266 |  |  |  |
| Folate (folic acid) | `folate` | vitamins | nmol/L | ng/mL×2.266 |  |  |  |
| Folate (vitamin B9) | `folate` | vitamins | nmol/L | ng/mL×2.266 |  |  |  |
| Folic acid | `folate` | vitamins | nmol/L | ng/mL×2.266 |  |  |  |
| Selenium | `selenium` | vitamins | µmol/L | µg/L×0.01266; mcg/L×0.01266 |  |  | Plasma and serum selenium mapped together. |
| Vitamin A (retinol) | `vitamin_a` | vitamins | mg/L | mg/L×1 |  |  |  |
| Vitamin B1 (thiamine) | `vitamin_b1` | vitamins | µg/L | mcg/L×1 |  |  |  |
| Vitamin B12 | `vitamin_b12` | vitamins | pmol/L | pg/mL×0.7378; pmol/L×1 |  | 14685-2 |  |
| Vitamin B6 | `vitamin_b6` | vitamins | µg/L | mcg/L×1 |  |  |  |
| Vitamin C | `vitamin_c` | vitamins | mg/L | mg/L×1 |  |  |  |
| 25-hydroxyvitamin D | `vitamin_d_25oh` | vitamins | nmol/L | ng/mL×2.496 |  |  |  |
| Vitamin E (alpha-tocopherol) | `vitamin_e` | vitamins | mg/L | mg/L×1 |  |  |  |
| Vitamin E/cholesterol ratio | `vitamin_e_chol_ratio` | vitamins | µmol/mmol | µmol/mmol×1 |  |  |  |
| Zinc | `zinc` | vitamins | µmol/L | µg/dL×0.153 |  |  | Plasma and serum zinc mapped together. |
