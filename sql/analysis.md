# NCBI Gene Data Analysis

## Overview

After loading human gene information from the NCBI Entrez API into PostgreSQL, SQL analysis was performed to understand the structure, distribution, and quality of the extracted dataset.

The analysis focuses on:

- Dataset overview
- Data quality validation
- Chromosome-level distribution
- Gene description analysis
- Gene symbol patterns
- Advanced analytical queries using SQL window functions and CTEs


---

# Dataset Overview

The `genes` table contains structured information extracted from the NCBI Gene database.

### Table Schema

| Column | Description |
|---|---|
| gene_id | Unique identifier assigned to each gene |
| symbol | Official gene symbol |
| description | Gene description provided by NCBI |
| chromosome | Chromosome location of the gene |


---

# Analysis Performed


## 1. Dataset Size

### Question

How many genes were successfully loaded into PostgreSQL?

### SQL Approach

Used `COUNT(*)` aggregation to determine the total number of records stored in the database.

### Purpose

This validates that the ETL pipeline successfully extracted and loaded the expected number of records.


---

# 2. Data Quality Checks

## Duplicate Gene IDs

### Question

Are there any duplicate gene identifiers?

### Approach

Grouped records by `gene_id` and identified IDs appearing more than once.

### Purpose

Ensures that each gene entry represents a unique biological entity.


---

## Missing Value Analysis

### Question

Are important fields missing values?

Checked columns:

- Gene ID
- Gene symbol
- Chromosome

### Purpose

Missing values can affect downstream analysis and should be identified before further processing.


---

# 3. Chromosome Distribution Analysis

## Genes per Chromosome

### Question

How are genes distributed across chromosomes?

### Analysis

Genes were grouped by chromosome and counted.

### Insights

This analysis helps understand the distribution of extracted genes across different chromosome locations.


---

## Chromosome Ranking

### Question

Which chromosomes contain the highest number of genes?

### Approach

Used SQL window functions to rank chromosomes based on gene count.

### Purpose

Demonstrates analytical ranking using SQL.


---

# 4. Gene Description Analysis


## Description Length Analysis

### Question

Which genes have the most detailed descriptions?

### Approach

Calculated the length of each gene description using string functions.

### Purpose

Helps profile the textual information available in the dataset.


---

## Keyword Search

### Question

Can genes be filtered based on biological keywords?

### Example

Search descriptions containing terms such as:

- protein
- cancer
- receptor

### Purpose

Demonstrates text-based filtering and exploration of biological information.


---

# 5. Gene Symbol Analysis


## Symbol Pattern Analysis

### Question

What patterns exist in gene symbols?

### Analysis

Examined:

- Symbol length
- Starting letters
- Frequency distribution

### Purpose

Provides insight into naming patterns within the dataset.


---

# 6. Advanced SQL Analysis


## Common Table Expressions (CTEs)

Used CTEs to:

- Calculate chromosome statistics
- Compare chromosome-level gene counts
- Filter based on calculated metrics


---

## Window Functions

Applied window functions for:

- Ranking chromosomes
- Calculating averages
- Generating cumulative counts


### Purpose

Demonstrates advanced analytical SQL techniques commonly used in data engineering and analytics workflows.


---

# 7. Dataset Profiling Summary

The final analysis provides:

- Total number of genes
- Number of chromosomes represented
- Number of unique gene symbols
- Average description length


This gives an overall understanding of the extracted dataset.


---

# Key Learnings

Through this analysis, the project demonstrates:

- Extracting data from external APIs
- Storing structured data in PostgreSQL
- Performing analytical SQL queries
- Validating data quality
- Using advanced SQL techniques for data exploration


---

# Future Use Cases

The analyzed dataset can serve as a foundation for:

- Biological dashboards
- Gene search applications
- Integration with additional biomedical datasets
- Machine learning experiments after adding suitable biological features and labels