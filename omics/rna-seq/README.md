# RNA-seq

Blood RNA-seq from one patient, sampled repeatedly from October 2025 onwards. Each sample is one folder, named `<collection date>_<provider>_<sample type>`, holding processed results (gene and transcript expression, immune cell-type estimates, TCR/BCR clonotypes, QC) and a `README.md` with the sample, library and processing details.

HLA typing (from whole-genome sequencing, confirmed by these RNA samples) is in [`PATIENT.md`](../../PATIENT.md#hla-typing).

## Samples

| Provider | Sample type | Library | Notes |
|---|---|---|---|
| Amatica Health | whole blood | ribo-depleted total RNA, stranded (forward), paired-end | |
| Novogene | whole blood | ribo-depleted total RNA, stranded (reverse), paired-end 150 bp | 50–70 M read pairs; the 2026-05-26 library behaves as unstranded and was quantified as unstranded |
| Plasmidsaurus | PBMC | poly-A mRNA, stranded (forward), single-end ~92 bp | 4–21 M reads |

Strandedness was detected from the data for every sample.

**Use `tpm_pc` to compare expression.** In the whole-blood (ribo-depleted total RNA) libraries, protein-coding genes hold 80–90% of reads but only 5–10% of raw TPM: short intronic non-coding genes (miRNA, snoRNA, misc_RNA) are inflated by their tiny lengths. `tpm_pc` is TPM recalculated over protein-coding genes only (sums to 1,000,000), which removes that distortion and is the comparable measure across samples and providers. Raw `tpm` is kept for completeness.

The providers differ in sample type and library prep, which changes measured expression substantially (e.g. ribo-depleted total RNA includes intronic and non-coding reads that poly-A selection removes). Compare samples within a provider; compare across providers only with batch-aware methods.

## Files in each sample folder

Each sample folder has one subfolder per data type, named after the pipeline stage that produced it. Every table is a TSV, and nearly every TSV has a **JSON Lines sidecar** with the same name (`.jsonl`, or `.jsonl.gz` when large) whose records also carry `sample` and `collection_date`, with numbers and nulls typed. Large per-position tables are TSV only. Files over 200 KB are gzipped.

| Folder | Contents |
|---|---|
| `expression/` | Gene-level TPM, protein-coding TPM (`tpm_pc`) and counts with Ensembl ID and gene type; transcript-level TPM and estimated reads (Salmon) |
| `star/` | Strand-aware gene counts (`ReadsPerGene`), splice junctions (`SJ.out.tab`), alignment summary |
| `deconvolution/` | Immune cell-type estimates from the method designed for the sample type (see below) |
| `trust4/` | TCR and BCR clonotypes (TRUST4) |
| `pathways/` | ssGSEA pathway scores (Hallmark, immunologic, WikiPathways): raw enrichment scores over protein-coding genes |
| `pathway_activity/` | PROGENy signalling pathway activity (decoupleR multivariate linear model on log2 protein-coding TPM) |
| `tf_activity/` | Transcription factor activity (CollecTRI, decoupleR normalized weighted mean on log2 protein-coding TPM; fixed seed, so scores are reproducible) |
| `te_expression/` | Transposable element (including HERV) counts per element, family and class |
| `transcript_stability/` | Per-gene exonic/intronic, antisense and 5'/3' counts |
| `splicing_productivity/` | Per-gene productive, NMD-targeted and retained-intron expression |
| `pre_rrna/` | 45S pre-rRNA region counts, processing ratios and coverage; per-position fragment-end profiles (paired-end samples only). `junction_reads` undercounts spanning fragments in paired-end samples: only the leftmost mate of each pair is tested, so compare `spanning_fraction` within a provider, not across providers |
| `circrna/` | Circular RNA calls |
| `mito_transcriptome/` | Mitochondrial gene expression, chrM read fraction, mito-nuclear ratio |
| `qc/` | Read counts, base quality, duplication and mapping rates |

Each folder's `README.md` lists every file, the sample and library details, tool versions and lab records collected within three days. `MANIFEST.csv` and `SHA256SUMS` give the size and SHA-256 of every file. Older samples may lack a few outputs added to the pipeline later.

**Cell-type deconvolution** files are named after the method:

| File | Method | Samples | Values |
|---|---|---|---|
| `deconvolution/quantiseq.tsv` | quanTIseq | All | Fraction of all cells (0–1, sums to 1), including neutrophils and an "uncharacterized cell" remainder. The same method across the whole series |
| `deconvolution/abis.tsv` | ABIS | PBMC only (built for PBMC) | Absolute abundance as % of PBMC, with finer T/B/myeloid subsets. Does not sum to 100, and small negative values are fit noise |

Both were run with immunedeconv 2.1.0 in blood mode (`tumor = FALSE`). The input is TPM recalculated over protein-coding genes plus every gene in the method's signature, excluding ribosomal-protein, mitochondrial and globin genes; those take a large, library-dependent share of TPM (up to ~50% in the PBMC libraries) and would otherwise compress the immune marker genes. Every row carries `method` and `unit`, so `FROM 'omics/rna-seq/*/deconvolution/*.jsonl'` reads both; compare values only within a method.

Pathway and activity scores are single-sample methods: they rank genes within the sample and involve no control cohort. ssGSEA scores are raw (unnormalized) enrichment scores, typically in the thousands. GSVA's usual normalization divides by the score range of each run, which in single-sample runs differs per sample; raw scores are on a common scale, so a pathway can be followed across samples, and adding a sample never changes existing values. Compare across providers with care, since sample type and library prep differ. Values are not normalised across samples.

## Querying all samples

Every JSON Lines file carries `sample` and `collection_date`, so one glob reads the whole series. With [DuckDB](https://duckdb.org):

```sql
-- One gene over time, all samples
SELECT collection_date, sample, tpm_pc, count
FROM 'omics/rna-seq/*/expression/genes.jsonl.gz'
WHERE gene = 'IFI27'
ORDER BY collection_date;

-- TCR/BCR clonotypes per chain per sample
SELECT collection_date, chain, count(*) AS clonotypes
FROM 'omics/rna-seq/*/trust4/clonotypes.jsonl'
GROUP BY ALL
ORDER BY collection_date, chain;

-- QC across samples
SELECT * FROM 'omics/rna-seq/*/qc/qc.json' ORDER BY collection_date;
```

## Raw data

Full pipeline outputs (alignments, splicing, RNA editing, pathogen screening and more) and raw reads (FASTQ) are not published here and are available to researchers on request.
