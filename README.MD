# NCBI Gene ETL Pipeline

A Python-based ETL pipeline that extracts human gene information from the **NCBI Gene database**, transforms semi-structured API responses into structured datasets, and loads the processed data into **PostgreSQL** for storage and analysis.

---

# Project Objective

This project demonstrates an end-to-end data engineering workflow by building a pipeline that collects biological data from a public API, processes semi-structured information, and stores analytical-ready data in a relational database.

The project combines **Bioinformatics data sources** with **Data Engineering practices** such as ETL design, database management, logging, and configuration handling.

---

# Key Features

- Extracts human gene metadata from the NCBI public API
- Processes JSON responses into structured tabular data
- Loads transformed data into PostgreSQL
- Implements modular ETL pipeline architecture
- Uses environment variables for secure configuration management
- Includes logging and exception handling
- Maintains separation between extraction, transformation, and loading components

---

# Architecture

```
                         NCBI Gene API
                              |
                              |
                              v
                       get_gene_ids.py
                              |
                              v
                         extract.py
                    (Requests + E-utilities)
                              |
                              |
                              v
                    raw_gene_data.json
                              |
                              |
                              v
                       transform.py
                         (Pandas)
                              |
                              |
                              v
                    Structured Gene Data
                              |
                              |
                              v
                         load.py
                (SQLAlchemy + PostgreSQL)
                              |
                              |
                              v
                         PostgreSQL
```

---

# Tech Stack

| Category | Technology |
|----------|------------|
| Programming Language | Python |
| Data Processing | Pandas |
| API Integration | Requests |
| Database | PostgreSQL |
| Database Connectivity | SQLAlchemy, Psycopg2 |
| Configuration Management | python-dotenv |
| Logging | Python Logging Module |
| Version Control | Git |

---

# Project Structure

```
NCBI_Gene_ETL_Project

│
├── data/
│   └── raw_gene_data.json
│
├── logs/
│   └── pipeline.log
│
├── src/
│   ├── main.py
│   ├── get_gene_ids.py
│   ├── extract.py
│   ├── transform.py
│   ├── load.py
│   ├── config.py
│   └── logger.py
│
├── requirements.txt
├── .gitignore
├── .env.example
└── README.md
```

---

# ETL Workflow

## Extract

The extraction layer retrieves human gene information from the **NCBI Gene database** using NCBI E-utilities APIs.

### Process

- Retrieve gene identifiers using the ESearch API
- Fetch detailed gene information using the ESummary API
- Store extracted responses as JSON data

### Extracted Attributes

| Attribute | Description |
|-----------|-------------|
| gene_id | Unique NCBI gene identifier |
| symbol | Gene symbol |
| description | Gene description |
| chromosome | Chromosome location |

---

## Transform

The transformation layer converts raw JSON responses into structured datasets using Pandas.

### Operations performed

- Select required fields
- Clean and organize extracted information
- Convert data into tabular format
- Prepare records for database insertion

Example transformed data:

| gene_id | symbol | description | chromosome |
|---------|--------|-------------|------------|
|150074658|MCTP2-AS1|MCTP2 antisense RNA 1|15|
|150074656|ST8SIA2-AS2|ST8SIA2 antisense RNA 2|15|

---

## Load

The loading layer inserts processed gene records into PostgreSQL using SQLAlchemy.

## Database Schema

Table:

```
genes
```

Schema:

```sql
CREATE TABLE genes (
    gene_id BIGINT PRIMARY KEY,
    symbol VARCHAR(100),
    description TEXT,
    chromosome VARCHAR(20)
);
```

---

# Logging and Error Handling

The pipeline implements structured logging to monitor execution and identify failures.

Tracked events:

- Pipeline execution status
- API extraction progress
- Transformation completion
- Database loading status
- Exception details

Example log output:

```
INFO - ETL PIPELINE STARTED
INFO - Extraction started
INFO - Successfully extracted 50 gene IDs
INFO - Transformation completed
INFO - Loading completed. Rows inserted: 50
INFO - ETL PIPELINE COMPLETED SUCCESSFULLY
```

---

# Configuration Management

Database credentials are managed using environment variables instead of hardcoding sensitive information.

Example `.env` configuration:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=bioinformatics
DB_USER=postgres
DB_PASSWORD=your_password
```

The project uses `python-dotenv` to securely load configuration values during execution.

---

# Installation and Setup

## Clone Repository

```bash
git clone <repository-url>

cd NCBI_Gene_ETL_Project
```

---

## Create Virtual Environment

```bash
python -m venv .venv
```

Activate:

```bash
.venv\Scripts\activate
```

---

## Install Dependencies

```bash
pip install -r requirements.txt
```

---

## Configure Environment Variables

Create a `.env` file in the project root:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=bioinformatics
DB_USER=postgres
DB_PASSWORD=your_password
```

---

# Running the Pipeline

Execute:

```bash
python src/main.py
```

The complete workflow runs automatically:

```
Extract → Transform → Load
```

After successful execution:

- Gene data is stored in PostgreSQL
- Pipeline execution details are saved in logs

---

# Data Analysis

The PostgreSQL dataset can be analyzed using SQL queries.

Examples:

- Gene distribution across chromosomes
- Gene count analysis
- Data quality checks
- Duplicate detection
- Gene metadata exploration

SQL analysis queries are available in:

```
analysis/
├── analysis.sql
└── analysis.md
```

---

# Results

The pipeline successfully:

- Retrieves human gene information from NCBI
- Converts semi-structured API responses into structured datasets
- Stores processed records in PostgreSQL
- Generates execution logs for monitoring

---

# Author

**Abhiram Bharadwaj**

GitHub: https://github.com/AbhiramT145