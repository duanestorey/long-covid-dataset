-- 04 · T- and B-cell receptor repertoire over time (TRUST4 clonotypes from RNA-seq)
-- Run from the repo root:  duckdb data/longcovid.duckdb < examples/04_tcr_bcr_repertoire.sql
-- Chains: TRA/TRB (alpha-beta T cells), TRG/TRD (gamma-delta T cells), IGH/IGK/IGL (B cells).
-- Clonotype counts depend on sequencing depth and specimen; compare within a provider.

-- Clonotypes per chain per sample
PIVOT (SELECT collection_date, provider, chain, count(*) AS n
       FROM rna_clonotypes GROUP BY ALL)
ON chain USING sum(n) ORDER BY provider, collection_date;

-- Repertoire diversity (Shannon entropy) and clonality of the TCR beta chain
SELECT collection_date, provider, count(*) AS clonotypes,
       round(-sum(p * ln(p)), 3) AS shannon,
       round(1 - (-sum(p * ln(p))) / ln(count(*)), 3) AS clonality,   -- 0 = even, 1 = one dominant clone
       round(max(p) * 100, 1) AS top_clone_pct
FROM (SELECT sample, collection_date, provider, count / sum(count) OVER (PARTITION BY sample) AS p
      FROM rna_clonotypes WHERE chain = 'TRB')
GROUP BY ALL ORDER BY provider, collection_date;

-- Persistent clones: TCR beta CDR3 sequences seen at several timepoints
SELECT cdr3aa, v, j, count(DISTINCT sample) AS timepoints,
       min(collection_date) AS first_seen, max(collection_date) AS last_seen,
       round(max(frequency) * 100, 2) AS max_freq_pct
FROM rna_clonotypes
WHERE chain = 'TRB' AND regexp_full_match(cdr3aa, '[A-Z]+')   -- productive, in-frame CDR3s only
GROUP BY ALL HAVING timepoints >= 3 ORDER BY timepoints DESC, max_freq_pct DESC LIMIT 20;

-- Overlap between consecutive samples of the same provider (Jaccard index on TRB CDR3 amino acids)
WITH s AS (SELECT DISTINCT sample, collection_date, provider, cdr3aa
           FROM rna_clonotypes WHERE chain = 'TRB'),
     pairs AS (SELECT a.sample AS s1, b.sample AS s2, a.provider
               FROM (SELECT DISTINCT sample, collection_date, provider FROM s) a
               JOIN (SELECT DISTINCT sample, collection_date, provider FROM s) b
                 ON a.provider = b.provider AND b.collection_date > a.collection_date
               QUALIFY row_number() OVER (PARTITION BY a.sample ORDER BY b.collection_date) = 1)
SELECT p.provider, p.s1, p.s2,
       count(*) FILTER (WHERE x.cdr3aa IS NOT NULL AND y.cdr3aa IS NOT NULL) AS shared,
       round(count(*) FILTER (WHERE x.cdr3aa IS NOT NULL AND y.cdr3aa IS NOT NULL) / count(*), 3) AS jaccard
FROM pairs p
JOIN (SELECT DISTINCT cdr3aa FROM s) u ON TRUE
LEFT JOIN s x ON x.sample = p.s1 AND x.cdr3aa = u.cdr3aa
LEFT JOIN s y ON y.sample = p.s2 AND y.cdr3aa = u.cdr3aa
WHERE x.cdr3aa IS NOT NULL OR y.cdr3aa IS NOT NULL
GROUP BY ALL ORDER BY p.provider, p.s1;
