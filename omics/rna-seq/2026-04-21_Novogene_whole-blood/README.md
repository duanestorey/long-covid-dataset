# 2026-04-21 Novogene whole blood RNA-seq

## Sample
- **Collection date:** 2026-04-21
- **Sample type:** whole blood
- **Provider / sequencing lab:** Novogene
- **Labs within 3 days:** [`2026-04-20_Labs_ImmunePanel-CovidAb_Teletest.md`](../../../records/2026-04-20_Labs_ImmunePanel-CovidAb_Teletest.md) (-1 day); [`2026-04-24_Labs_General-Iron-Thyroid-Cortisol-Urine_Sanitas.md`](../../../records/2026-04-24_Labs_General-Iron-Thyroid-Cortisol-Urine_Sanitas.md) (+3 days)

## Library and sequencing
- **Library prep:** ribo-depleted total RNA, stranded (reverse, RF), paired-end 150 bp
- **Depth:** 50.4 M read pairs. The raw read count (101,347,076) is identical to the 2026-03-31 sample. These are separate libraries from separate sequencing runs (their quality, mapping and expression differ); the identical count is most likely because the provider capped each delivery at the same ordered output.
- **Quality:** Q30 95.5%, GC 45.9%, duplication 20.6%
- **Mapping:** 90.07% uniquely mapped (STAR), 27.97% mapped (Salmon)

## Processing
- **Reference:** GRCh38 with GENCODE v44 annotation
- **Trimming / QC:** fastp 0.24.0
- **Alignment:** STAR 2.7.11b (two-pass)
- **Gene quantification:** Gene counts from STAR GeneCounts (strand-aware); TPM from those counts and effective gene lengths from the annotation
- **Transcript quantification:** Salmon 1.10.3 (library type ISR, 30 bootstraps)
- **Single-sample pathway scores:** ssGSEA (GSVA; raw enrichment scores over protein-coding genes, not normalized, so comparable across samples), PROGENy and CollecTRI transcription-factor activity (decoupleR). No control cohort is involved.
- **Cell-type deconvolution** (immunedeconv 2.1.0, blood mode `tumor = FALSE`; input TPM recalculated over protein-coding genes plus each method's signature genes, excluding ribosomal-protein, mitochondrial and globin genes):
  - quanTIseq: Fraction of all cells (0-1, sums to 1; includes neutrophils and an 'uncharacterized cell' remainder). In blood, its 'Macrophage M1/M2' classes capture monocyte-like signal
- **TCR/BCR repertoire:** TRUST4 1.1.5

Values are not normalised across samples. Samples from different providers used different library
preps (see [`../README.md`](../README.md)); compare across providers with care.

## Files
See [`MANIFEST.csv`](MANIFEST.csv) (size and SHA-256 for each file) and [`SHA256SUMS`](SHA256SUMS).

| File | Description |
|---|---|
| `circrna/circrna.jsonl.gz` | JSON Lines version of `circrna.tsv.gz` |
| `circrna/circrna.tsv.gz` | Circular RNA calls (CIRCexplorer2) |
| `deconvolution/quantiseq.jsonl` | JSON Lines version of `quantiseq.tsv` |
| `deconvolution/quantiseq.tsv` | quanTIseq immune cell-type estimates: Fraction of all cells (0-1, sums to 1; includes neutrophils and an 'uncharacterized cell' remainder). In blood, its 'Macrophage M1/M2' classes capture monocyte-like signal |
| `expression/genes.jsonl.gz` | Gene-level TPM, protein-coding TPM (tpm_pc) and read counts (JSON Lines) |
| `expression/genes.tsv.gz` | Gene-level TPM, protein-coding TPM (tpm_pc) and read counts |
| `expression/transcripts.tsv.gz` | Transcript-level TPM and estimated reads (Salmon) |
| `mito_transcriptome/chrm_fraction.jsonl` | JSON Lines version of `chrm_fraction.txt` |
| `mito_transcriptome/chrm_fraction.txt` | Fraction of reads mapping to chrM |
| `mito_transcriptome/mitonuclear_ratio.jsonl` | JSON Lines version of `mitonuclear_ratio.txt` |
| `mito_transcriptome/mitonuclear_ratio.txt` | Mitochondrial vs nuclear OXPHOS expression |
| `mito_transcriptome/mt_expression.jsonl` | JSON Lines version of `mt_expression.tsv` |
| `mito_transcriptome/mt_expression.tsv` | Mitochondrial gene expression |
| `pathway_activity/progeny_scores.jsonl` | JSON Lines version of `progeny_scores.tsv` |
| `pathway_activity/progeny_scores.tsv` | PROGENy signalling pathway activity (decoupleR multivariate linear model, log2 protein-coding TPM) |
| `pathways/ssgsea_hallmark.jsonl` | JSON Lines version of `ssgsea_hallmark.tsv` |
| `pathways/ssgsea_hallmark.tsv` | ssGSEA raw enrichment scores (protein-coding genes, unnormalized, comparable across samples), MSigDB Hallmark |
| `pathways/ssgsea_immunologic.jsonl.gz` | JSON Lines version of `ssgsea_immunologic.tsv.gz` |
| `pathways/ssgsea_immunologic.tsv.gz` | ssGSEA raw enrichment scores (protein-coding genes, unnormalized, comparable across samples), MSigDB immunologic signatures |
| `pathways/ssgsea_wikipathways.jsonl.gz` | JSON Lines version of `ssgsea_wikipathways.tsv.gz` |
| `pathways/ssgsea_wikipathways.tsv.gz` | ssGSEA raw enrichment scores (protein-coding genes, unnormalized, comparable across samples), WikiPathways |
| `pre_rrna/coverage_profile.jsonl` | JSON Lines version of `coverage_profile.tsv` |
| `pre_rrna/coverage_profile.tsv` | Binned coverage across the 45S pre-rRNA |
| `pre_rrna/junction_reads.jsonl` | JSON Lines version of `junction_reads.tsv` |
| `pre_rrna/junction_reads.tsv` | Reads spanning pre-rRNA processing sites |
| `pre_rrna/position_profiles.tsv.gz` | Per-position depth and fragment ends across the 45S pre-rRNA |
| `pre_rrna/position_profiles_stats.jsonl` | JSON Lines version of `position_profiles_stats.tsv` |
| `pre_rrna/position_profiles_stats.tsv` | Summary statistics for the position profiles |
| `pre_rrna/region_counts.jsonl` | JSON Lines version of `region_counts.tsv` |
| `pre_rrna/region_counts.tsv` | Read counts per pre-rRNA region |
| `pre_rrna/region_ratios.jsonl` | JSON Lines version of `region_ratios.tsv` |
| `pre_rrna/region_ratios.tsv` | pre-rRNA processing ratios |
| `qc/qc.json` | Read counts, quality and mapping metrics |
| `splicing_productivity/gene_productivity.jsonl.gz` | JSON Lines version of `gene_productivity.tsv.gz` |
| `splicing_productivity/gene_productivity.tsv.gz` | Per-gene productive, NMD-targeted and retained-intron TPM |
| `splicing_productivity/summary.json` | Sample-level splicing productivity summary |
| `star/Log.final.jsonl` | JSON Lines version of `Log.final.out` |
| `star/Log.final.out` | STAR alignment summary |
| `star/ReadsPerGene.jsonl.gz` | JSON Lines version of `ReadsPerGene.out.tab.gz` |
| `star/ReadsPerGene.out.tab.gz` | STAR gene counts: unstranded, sense and antisense columns |
| `star/SJ.out.tab.gz` | STAR splice junctions |
| `te_expression/class_counts.jsonl` | JSON Lines version of `class_counts.tsv` |
| `te_expression/class_counts.tsv` | Transposable element counts per class |
| `te_expression/family_counts.jsonl` | JSON Lines version of `family_counts.tsv` |
| `te_expression/family_counts.tsv` | Transposable element counts per family |
| `te_expression/te_counts.jsonl.gz` | JSON Lines version of `te_counts.tsv.gz` |
| `te_expression/te_counts.tsv.gz` | Transposable element counts per element (LTR, LINE, retroposon) |
| `tf_activity/tf_scores.jsonl.gz` | JSON Lines version of `tf_scores.tsv.gz` |
| `tf_activity/tf_scores.tsv.gz` | Transcription factor activity (decoupleR normalized weighted mean, CollecTRI network, log2 protein-coding TPM, seed 42) |
| `transcript_stability/extended_counts.jsonl.gz` | JSON Lines version of `extended_counts.tsv.gz` |
| `transcript_stability/extended_counts.tsv.gz` | Per-gene intronic, antisense and 5'/3' counts |
| `transcript_stability/intron_exon_ratios.jsonl.gz` | JSON Lines version of `intron_exon_ratios.tsv.gz` |
| `transcript_stability/intron_exon_ratios.tsv.gz` | Per-gene exonic and intronic counts and their ratio |
| `transcript_stability/lncrna_counts.jsonl.gz` | JSON Lines version of `lncrna_counts.tsv.gz` |
| `transcript_stability/lncrna_counts.tsv.gz` | lncRNA exonic and antisense counts |
| `trust4/clonotypes.jsonl` | TCR/BCR clonotypes (TRUST4, JSON Lines) |
| `trust4/clonotypes.tsv` | TCR/BCR clonotypes (TRUST4) |

Full pipeline outputs and raw reads (FASTQ) are available to researchers on request.
