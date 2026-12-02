-- ============================================================
-- NCBI Gene ETL Pipeline - SQL Analysis
-- Database: PostgreSQL
-- Table: genes
-- ============================================================



-- ============================================================
-- 1. Dataset Overview
-- ============================================================

-- Total number of genes loaded

SELECT 
    COUNT(*) AS total_genes
FROM genes;



-- ============================================================
-- 2. Basic Data Quality Checks
-- ============================================================


-- Check duplicate gene IDs

SELECT
    gene_id,
    COUNT(*) AS occurrences
FROM genes
GROUP BY gene_id
HAVING COUNT(*) > 1;



-- Check missing values

SELECT
    COUNT(*) FILTER (WHERE gene_id IS NULL) AS missing_gene_ids,
    COUNT(*) FILTER (WHERE symbol IS NULL) AS missing_symbols,
    COUNT(*) FILTER (WHERE chromosome IS NULL) AS missing_chromosomes
FROM genes;



-- ============================================================
-- 3. Chromosome Analysis
-- ============================================================


-- Number of genes present on each chromosome

SELECT
    chromosome,
    COUNT(*) AS gene_count
FROM genes
GROUP BY chromosome
ORDER BY gene_count DESC;



-- Average number of genes per chromosome

SELECT
    AVG(gene_count) AS average_genes_per_chromosome
FROM
(
    SELECT
        chromosome,
        COUNT(*) AS gene_count
    FROM genes
    GROUP BY chromosome
) chromosome_summary;



-- Chromosomes containing more genes than average

WITH chromosome_counts AS
(
    SELECT
        chromosome,
        COUNT(*) AS gene_count
    FROM genes
    GROUP BY chromosome
)

SELECT
    chromosome,
    gene_count
FROM chromosome_counts
WHERE gene_count >
(
    SELECT AVG(gene_count)
    FROM chromosome_counts
)
ORDER BY gene_count DESC;



-- ============================================================
-- 4. Gene Ranking Analysis
-- ============================================================


-- Rank chromosomes based on gene count

SELECT
    chromosome,
    COUNT(*) AS gene_count,
    RANK() OVER(
        ORDER BY COUNT(*) DESC
    ) AS chromosome_rank
FROM genes
GROUP BY chromosome;



-- Top 10 chromosomes by gene count

SELECT
    chromosome,
    COUNT(*) AS gene_count
FROM genes
GROUP BY chromosome
ORDER BY gene_count DESC
LIMIT 10;



-- ============================================================
-- 5. Gene Description Analysis
-- ============================================================


-- Genes with longest descriptions

SELECT
    symbol,
    LENGTH(description) AS description_length
FROM genes
ORDER BY description_length DESC
LIMIT 10;



-- Average description length

SELECT
    AVG(LENGTH(description)) AS average_description_length
FROM genes;



-- Find genes containing specific keywords

SELECT
    symbol,
    description
FROM genes
WHERE description ILIKE '%protein%';



-- ============================================================
-- 6. Symbol Analysis
-- ============================================================


-- Find genes with the longest symbols

SELECT
    symbol,
    LENGTH(symbol) AS symbol_length
FROM genes
ORDER BY symbol_length DESC;



-- Count genes by first letter of symbol

SELECT
    LEFT(symbol,1) AS starting_letter,
    COUNT(*) AS gene_count
FROM genes
GROUP BY starting_letter
ORDER BY gene_count DESC;



-- ============================================================
-- 7. Advanced Window Functions
-- ============================================================


-- Compare each chromosome gene count with overall average

SELECT
    chromosome,
    gene_count,

    ROUND(
        AVG(gene_count) OVER(),
        2
    ) AS overall_average

FROM
(
    SELECT
        chromosome,
        COUNT(*) AS gene_count
    FROM genes
    GROUP BY chromosome
) chromosome_data;



-- Running total of genes by chromosome

SELECT
    chromosome,
    gene_count,

    SUM(gene_count) OVER(
        ORDER BY chromosome
    ) AS cumulative_genes

FROM
(
    SELECT
        chromosome,
        COUNT(*) AS gene_count
    FROM genes
    GROUP BY chromosome
) chromosome_summary;



-- ============================================================
-- 8. Advanced Filtering
-- ============================================================


-- Genes belonging to chromosomes with high gene density

WITH chromosome_density AS
(
    SELECT
        chromosome,
        COUNT(*) AS gene_count
    FROM genes
    GROUP BY chromosome
)

SELECT
    g.symbol,
    g.chromosome
FROM genes g
JOIN chromosome_density c
ON g.chromosome = c.chromosome
WHERE c.gene_count >
(
    SELECT AVG(gene_count)
    FROM chromosome_density
);



-- ============================================================
-- 9. Data Profiling
-- ============================================================


-- Count unique chromosomes

SELECT
    COUNT(DISTINCT chromosome)
    AS unique_chromosomes
FROM genes;



-- Count unique gene symbols

SELECT
    COUNT(DISTINCT symbol)
    AS unique_gene_symbols
FROM genes;



-- Dataset completeness percentage

SELECT

ROUND(
    (
        COUNT(*) FILTER(
            WHERE chromosome IS NOT NULL
        ) * 100.0
        /
        COUNT(*)
    ),
    2
)
AS chromosome_completeness_percentage

FROM genes;



-- ============================================================
-- 10. Final Biological Summary
-- ============================================================


SELECT

COUNT(*) AS total_genes,

COUNT(DISTINCT chromosome)
AS chromosomes_covered,

COUNT(DISTINCT symbol)
AS unique_symbols,

ROUND(
    AVG(LENGTH(description)),
    2
)
AS average_description_length

FROM genes;