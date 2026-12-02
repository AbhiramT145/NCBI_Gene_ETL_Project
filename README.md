# NCBI Gene ETL Pipeline

A Python-based ETL pipeline that extracts human gene information from the NCBI Entrez API, transforms the data into a structured format, and loads it into PostgreSQL for analysis.

The project demonstrates an end-to-end data engineering workflow including API extraction, data transformation, database loading, logging, Docker containerization, and SQL analysis.

---

## Project Overview

This project implements an ETL pipeline with three main stages:

### Extract
- Retrieves human gene information from the NCBI Entrez API.
- Uses NCBI ESearch and ESummary endpoints.
- Extracts gene metadata such as:
  - Gene ID
  - Gene symbol
  - Description
  - Chromosome information

### Transform
- Converts API JSON responses into structured tabular data.
- Cleans and prepares the dataset using Pandas.
- Selects relevant fields required for analysis.

### Load
- Loads transformed data into a PostgreSQL database.
- Stores gene information in a structured `genes` table.
- Uses SQLAlchemy for database connectivity.

---

## Architecture

```
NCBI Entrez API
        |
        |
        v
Python ETL Pipeline
        |
        |
        v
PostgreSQL Database
        |
        |
        v
SQL Analysis
```

---

## Technologies Used

- Python
- Requests
- Pandas
- PostgreSQL
- SQLAlchemy
- Docker
- Docker Compose
- Python Logging
- Git/GitHub

---

## Project Structure

```
NCBI_Gene_ETL_Project/

│
├── src/
│   ├── main.py              # Pipeline orchestration
│   ├── extract.py           # API extraction logic
│   ├── transform.py         # Data transformation
│   ├── load.py              # PostgreSQL loading
│   ├── config.py            # Environment configuration
│   └── logger.py            # Logging configuration
│
├── sql/
│   └── analysis.sql         # SQL analysis queries
│
├── logs/
│   └── etl.log              # Pipeline execution logs
│
├── Dockerfile
├── docker-compose.yml
├── requirements.txt
├── .env.example
├── analysis.md
└── README.md
```

---

# Database Schema

The pipeline creates a PostgreSQL table:

## genes

| Column | Description |
|---|---|
| gene_id | Unique gene identifier |
| symbol | Official gene symbol |
| description | Gene description |
| chromosome | Chromosome location |

---

# Configuration

Database credentials are managed using environment variables.

Create a `.env` file based on `.env.example`:

```
POSTGRES_USER=your_username
POSTGRES_PASSWORD=your_password
POSTGRES_DB=your_database

DB_HOST=postgres
DB_PORT=5432
DB_NAME=your_database
DB_USER=your_username
DB_PASSWORD=your_password
```

Sensitive information is excluded from version control using `.gitignore`.

---

# Running the Project

## Using Docker

Build the ETL image:

```
docker build -t ncbi-etl .
```

Start the pipeline:

```
docker compose up
```

The pipeline will:

1. Start PostgreSQL
2. Run the ETL process
3. Extract gene data from NCBI
4. Transform the data
5. Load records into PostgreSQL

---

# Logging

The project uses Python's logging module.

Logs are available in:

```
logs/etl.log
```

The pipeline records:

- Pipeline start and completion
- Extraction status
- Transformation status
- Database loading status
- Errors and exceptions

---

# SQL Analysis

After loading data into PostgreSQL, SQL queries are used to analyze the dataset.

The analysis includes:

- Total number of genes
- Chromosome distribution
- Data quality checks
- Gene description analysis
- Gene symbol analysis
- Advanced SQL queries using:
  - CTEs
  - Window functions
  - Aggregations

Detailed analysis is available in:

```
analysis.md
```

---

# Key Features

- End-to-end ETL pipeline
- Real-world API integration
- PostgreSQL database storage
- Modular Python architecture
- Environment-based configuration
- Error handling and logging
- Dockerized deployment
- SQL-based data analysis

---

# Future Improvements

Possible extensions:

- Schedule pipeline execution using Apache Airflow
- Add automated testing
- Build dashboards using BI tools
- Add additional biomedical datasets
- Develop a gene search application

---

# Learning Outcomes

This project helped develop practical skills in:

- ETL pipeline development
- REST API integration
- Data transformation
- Database operations
- SQL analytics
- Docker containerization
- Data engineering workflow design