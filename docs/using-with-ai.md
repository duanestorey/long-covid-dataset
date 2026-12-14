# Using this data with AI tools and DuckDB

Everything here works on a plain `git clone`; no accounts are needed.

## 1. DuckDB (fastest way to query)

Install: `brew install duckdb` (macOS), or see [duckdb.org](https://duckdb.org/docs/installation/). Then, from the repo root:

```sh
duckdb -readonly data/longcovid.duckdb # opens a small database of ready-made views over the data files
```
```sql
SELECT * FROM analytes ORDER BY n_results DESC;                     -- what was measured
SELECT * FROM il6;                                                   -- IL-6 over time
SELECT date, value_std, source FROM series WHERE analyte_id = 'crp'; -- CRP in mg/L across all labs
SELECT * FROM out_of_range ORDER BY date DESC LIMIT 20;              -- recent abnormal results
SELECT * FROM rna_samples;                                           -- RNA-seq samples
SELECT rna_date, analyte_id, value, unit FROM rna_lab_pairs LIMIT 20; -- labs near each RNA sample
```

The views are defined in [`data/views.sql`](../data/views.sql). [`examples/`](../examples/) has runnable queries that combine the lab data and RNA-seq (DuckDB reads CSV/TSV/JSONL/Parquet directly and joins across them), e.g. `duckdb data/longcovid.duckdb < examples/04_tcr_bcr_repertoire.sql`.

If you edit `data/views.sql`, rebuild with `duckdb data/longcovid.duckdb < data/views.sql`.

## 2. Claude Code

Open the repo in Claude Code. It loads [`AGENTS.md`](../AGENTS.md) automatically (via `CLAUDE.md`), which explains how to interpret the data, and it will offer to enable the **DuckDB MCP server** in [`.mcp.json`](../.mcp.json); approve it. Then ask in plain language, e.g. *"How did lymphocyte counts change after the February 2024 admission?"*. The assistant writes and runs the SQL itself.

Requires [`uv`](https://docs.astral.sh/uv/) (`brew install uv`), which runs the MCP server (`mcp-server-motherduck`) on demand. The server opens the database **read-only**.

## 3. Claude Desktop, Cursor and other MCP clients

Add a DuckDB MCP server pointing at the views database, using an **absolute** path to your clone:

```json
{
  "mcpServers": {
    "longcovid-data": {
      "command": "uvx",
      "args": ["mcp-server-motherduck", "--db-path", "/absolute/path/to/long-covid-dataset/data/longcovid.duckdb"]
    }
  }
}
```

The views use paths relative to the repo root, so if a client starts the server from another directory, query the files directly instead, e.g. `SELECT * FROM read_json_auto('/absolute/path/to/long-covid-dataset/data/results.jsonl')`. Tip for the assistant: paste in [`AGENTS.md`](../AGENTS.md) or point it to that file first.

## 4. Chat assistants without tools

Upload or paste [`llms-full.txt`](../llms-full.txt) (all records in one file) or [`PATIENT.md`](../PATIENT.md) plus the relevant `labs/trends/*.md` files. `llms-full.txt` is large; for most questions `PATIENT.md` plus a few trend files is enough.

## 5. Python / R

```python
import pandas as pd
df = pd.read_json("data/results.jsonl", lines=True)
crp = df[(df.analyte_id == "crp") & ~df.reprint][["date", "value_std", "source"]]
```
```r
library(jsonlite); df <- stream_in(file("data/results.jsonl"))
```
