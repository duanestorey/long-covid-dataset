# Long COVID patient data release

One patient's medical records (labs, imaging and clinical reports, 2020–2026) as structured English text, plus **blood RNA-seq from 14 timepoints** (2025–2026) and **wearable data** (heart rate and sleep from 2021, HRV and ECGs from 2024), released for long COVID research.

> **Version 2.0.1** adds six documents: a 2021 treadmill stress test, a 2022 coronary CT angiogram and three December 2026 lab reports plus a chest X-ray. **Version 2.0.0** added wearable data: heart rate, HRV, sleep, activity, breathing, blood oxygen, temperature and ECGs from the patient's watches. A living dataset: corrections and new data are added in tagged releases (see [Versioning](#versioning-and-stability)). Licensed [CC BY-NC 4.0](LICENSE); commercial use by request.

**Start with [`PATIENT.md`](PATIENT.md)** for the overview, symptom timeline, key findings and HLA typing. AI tools should start with [`llms.txt`](llms.txt).

## What's in it

One patient's long COVID, documented in unusual depth and linked across clinical labs and gene expression. **Long COVID began in early 2024**, after a SARS-CoV-2 infection in December 2023. Records from 2020 to 2023 are earlier medical history, included for context (baseline labs, a 2021 vaccine reaction, neurological symptoms in 2023).

**Clinical records**
- **About 5,000 lab results** across **513 distinct lab tests**, from **208 medical documents** (December 2020 to December 2026); 5,208 results in all when Holter, stress-test, EMG, sleep-study, echo, cardiac CT and vital-sign measurements are included
- **138 tests measured on 10 or more separate days**, so you can follow them over years: white-cell count alone was measured on 91 different days
- **4 countries** (Spain, Canada, Poland, Bulgaria), **25 laboratories, hospitals and clinics**, **5 original languages**, all translated to English and mapped to canonical test IDs with standard units
- **11 imaging studies** (MRI, CT including coronary CT angiography, ultrasound, X-ray), **17 clinical reports** (emergency, neurology, inpatient, immunology, cardiology and echocardiography) and **5 physiological studies** (two 24-hour Holters, a treadmill stress test, overnight sleep study, EMG)
- **288 per-test trend files**, each value linked to its source document

**Blood RNA-seq**
- **14 samples over 13 months** (October 2025 to October 2026) from 3 providers: whole blood (ribo-depleted total RNA) and PBMC (poly-A)
- **About 921 million sequencing reads**: 403 million read pairs (whole blood) plus 115 million single-end reads (PBMC), roughly 130 billion bases
- **61,000 genes and 252,000 transcripts quantified per sample** (3.5 million transcript measurements)
- **About 5,900 gene sets and 757 transcription factors scored per sample**, plus immune cell-type estimates, TCR/BCR clonotypes, transposable elements including HERVs (688 subfamilies), about 29,600 circular RNAs, pre-rRNA processing and mitochondrial expression
- **13 of the 14 samples have a blood draw within 3 days**, linking 1,001 lab results to the gene-expression data

**Wearables**
- **Heart rate on 1,877 days from April 2021 to December 2026**, starting more than two and a half years before the infection: about **1.07 million readings**, summarised into 42,628 hourly and 1,880 daily rows (Garmin Instinct 2, then Apple Watch Ultra 2 and Ultra 4)
- **10,939 HRV (SDNN) readings** from September 2024, plus the watch's daily resting heart rate
- **1,760 nights of sleep** (April 2021 to December 2026): duration and time in core, deep and REM sleep and awake, with every stage segment (staged from September 2023)
- **Activity on 2,078 days** from April 2021 (14.6 million steps, active energy and exercise minutes, by day and by hour)
- **Breathing, blood oxygen and temperature during sleep** (Apple Watch, from late 2024): 38,073 respiratory-rate readings, 18,605 SpO2 readings and 658 nights of wrist temperature
- **209 single-lead ECG recordings** (September 2024 to December 2026): about 104 minutes of 512 Hz waveforms, **3.2 million voltage samples**, each with Apple's rhythm classification
- **121 lab dates linked** to the week of watch data before them

**Ready to analyse**: about 9 million rows of RNA tables plus 3.4 million rows of wearable data, a DuckDB database of ready-made views over everything, an MCP server configuration for AI assistants, and 15 worked SQL examples. No download step: clone and query.

## Quick start

```sh
git clone https://github.com/duanestorey/long-covid-dataset && cd long-covid-dataset
duckdb -readonly data/longcovid.duckdb -c "SELECT * FROM il6"        # query the data (brew install duckdb)
duckdb -readonly data/longcovid.duckdb < examples/03_cytokines_blood_vs_rna.sql   # labs + RNA together
```

**With an AI assistant:** open the repo in Claude Code (or Codex, Cursor…), approve the DuckDB server it offers (`.mcp.json`). [`AGENTS.md`](AGENTS.md) tells the assistant how to read the data correctly (Claude Code loads it automatically; with other tools, point them to it first). Then ask questions in plain language. Other tools (Claude Desktop, Cursor, Python, R): see [`docs/using-with-ai.md`](docs/using-with-ai.md).

## Contents

| Path | What it is |
|---|---|
| [`PATIENT.md`](PATIENT.md) | Patient overview, symptom timeline, key findings, HLA typing |
| [`records/`](records/) | One English markdown file per source document (208), named `YYYY-MM-DD_Type_Contents_Source[_Flag].md`. YAML front matter, full results tables, translated clinical text, data-quality notes |
| [`labs/results.csv`](labs/results.csv) | Every lab result in one table (~6,000 rows) |
| [`data/results.jsonl`](data/results.jsonl) | The same rows as JSON Lines, typed (best for DuckDB / pandas) |
| [`data/records.jsonl`](data/records.jsonl) | One JSON object per document, results nested (for AI/RAG pipelines) |
| [`labs/trends/`](labs/trends/) | One file per test over time (288), plus `_<category>.md` overview tables |
| [`data/longcovid.duckdb`](data/longcovid.duckdb) | Small DuckDB database of ready-made views (defined in [`data/views.sql`](data/views.sql)) over labs (`results`, `analytes`, `series`, …), RNA-seq (`rna_genes`, `rna_clonotypes`, `rna_lab_pairs`, …) and wearables (`wearable_daily`, `wearable_sleep`, `wearable_ecg`, …, defined separately in [`data/views_wearables.sql`](data/views_wearables.sql)) |
| [`data/DICTIONARY.md`](data/DICTIONARY.md) | Definitions of every column and field |
| [`labs/test-map.md`](labs/test-map.md) | How each lab's test names map to a canonical `analyte_id`, standard unit and conversion factor |
| [`llms.txt`](llms.txt) / [`llms-full.txt`](llms-full.txt) | AI-oriented index / everything in one file |
| [`omics/rna-seq/`](omics/rna-seq/) | Blood RNA-seq, 14 samples: expression, immune cell estimates, TCR/BCR clonotypes, pathway scores, QC (TSV + JSON Lines). See its README |
| [`examples/`](examples/) | 15 runnable DuckDB queries combining labs, RNA-seq and wearables (cytokines in serum vs mRNA, TCR repertoire over time, cell types vs blood counts, heart rate and HRV around each CRP reading…) |
| [`wearables/`](wearables/) | Heart rate, sleep and activity (2021–2026), HRV, breathing, SpO2 and wrist temperature (2024–2026) and 209 ECG waveforms from the patient's watches. See its README |
| [`DATASETS.md`](DATASETS.md) | Index of omics datasets in this repo, with checksums; raw data on request |

## Using the data

Each result keeps the **original value, unit and reference range** exactly as printed, plus:
- `analyte_id`: a canonical test identifier across labs and languages
- `value_std` / `std_unit`: the value converted to one standard unit (not for assay-specific tests)
- `flag`: the lab's own flag, with `flag_source` (printed vs inferred)
- `derived_flag`: our comparison against the applicable range
- `reprint`: true for earlier values a lab re-printed in a later report. Exclude these to avoid double-counting.
- `assay_specific`: true where values from different labs or assays are **not** comparable (e.g. SARS-CoV-2 antibodies)

Example queries with [DuckDB](https://duckdb.org):

```sql
-- IL-6 over time, all labs
SELECT date, value, unit, reference_range, source
FROM 'data/results.jsonl'
WHERE analyte_id = 'il6' AND NOT reprint
ORDER BY date;

-- Tests most often outside their reference range
SELECT analyte_id, count(*) FILTER (WHERE derived_flag IN ('H','L')) AS out_of_range, count(*) AS total
FROM 'data/results.jsonl'
WHERE NOT reprint AND derived_flag IS NOT NULL
GROUP BY 1 HAVING total >= 5
ORDER BY out_of_range DESC;

-- Testosterone in one unit across labs (ng/mL and ng/dL sources)
SELECT date, value, unit, value_std, std_unit, source
FROM 'data/results.jsonl'
WHERE analyte_id = 'testosterone' AND NOT reprint
ORDER BY date;
```

## Versioning and stability

This is a living dataset, refined with each release. **File layouts, field names, test mappings (`analyte_id`), translations and data-quality notes may change between versions** as errors are corrected, new data is added and formats improve. Re-running the same query on a later version can give different results.

- **For reproducible work, pin a version.** Releases are tagged with semantic versions (`v1.0.0`, …). Cite and check out a tag (see [`CHANGELOG.md`](CHANGELOG.md) and [`CITATION.cff`](CITATION.cff)) rather than the latest `main`.
- **Breaking changes** (renamed fields, removed files, changed IDs) are listed in [`CHANGELOG.md`](CHANGELOG.md) for each release.
- **Corrections are expected.** If you find an error, please [open an issue](https://github.com/duanestorey/long-covid-dataset/issues/new/choose).

## How the records were made

The source documents (PDFs in Spanish, English, Polish, Bulgarian and Catalan) were redacted and then converted to English structured records. Original values, units, ranges and dates are preserved, and each record carries data-quality notes where the source is ambiguous or contains errors (e.g. wrong sex recorded, implausible units). Values were cross-checked against an independent extraction of the originals.

**Removed:** all personal identifiers (ID, health-card and insurance numbers, date of birth, exact age, addresses, phone numbers, emails, sample/report numbers, online access codes) and the names of clinicians, staff and third parties, who appear as roles ("the neurologist"). The patient's own redactions of some narrative content are preserved as `[redacted]`.

**Original documents and raw sequencing data** are held privately and may be made available to researchers on request: [open a data request](https://github.com/duanestorey/long-covid-dataset/issues/new/choose) or get in touch through [duanestorey.com](https://duanestorey.com).

## Supporting this work

Building this dataset has cost the patient about €20,000 in lab tests, sequencing and medical reports, plus countless hours collecting, translating and processing the results. If you'd like to help offset past and future costs, and help add new data for researchers, you can [sponsor this work on GitHub](https://github.com/sponsors/duanestorey).

Sponsorship is a contribution, not a purchase. It does not grant commercial-use rights (those still need separate written permission; see [License and terms of use](#license-and-terms-of-use)), and it does not influence what is tested, what is published, or how the data is processed. The data stays freely available under the same license either way.

Collaboration is just as welcome: if you can run an assay or an analysis, or are interested in the raw data, [open an issue](https://github.com/duanestorey/long-covid-dataset/issues/new/choose).

## Contact

Questions, corrections, collaboration, data or commercial-use requests: [open an issue](https://github.com/duanestorey/long-covid-dataset/issues/new/choose) or get in touch through [duanestorey.com](https://duanestorey.com).

## License and terms of use

The data and documentation are licensed under **[CC BY-NC 4.0](LICENSE)**: free to use, share and adapt for **non-commercial** purposes (research, education, personal learning, analysis with AI tools), with attribution. Please cite this repository and the release version (see [`CITATION.cff`](CITATION.cff)).

**Commercial use** (by or for a company, product or paid service) needs separate written permission. [Open an issue](https://github.com/duanestorey/long-covid-dataset/issues/new/choose) or get in touch through [duanestorey.com](https://duanestorey.com).

**Requests** from the patient. These are not license conditions, but please respect them:
- Link to this repository rather than re-hosting copies, so everyone uses the current, corrected version.
- Don't attempt to identify or contact anyone mentioned or implied in the records.
- Share what you learn: publications and findings are very welcome.

**Data-use labels** ([GA4GH DUO](https://github.com/EBISPOT/DUO)): `HMB` (health/medical/biomedical research), `NCU` (non-commercial use), `PUB` (publication requested).

**Not medical advice.** The records are provided as is, without warranty, for research.
