# Data Warehouse and Analytics Project

Welcome to the **Data Warehouse and Analytics Project** repository!

This project demonstrates the development of a modern data warehouse using **Microsoft SQL Server**, integrating data from CRM and ERP source systems into a centralized platform for data analysis and reporting.

The project follows industry-standard data engineering practices, including ETL pipelines, data cleansing, data integration, dimensional modeling, and SQL-based analytics.

## 📌 Project Overview

The goal of this project is to build a modern data warehouse that transforms raw business data into clean, structured, and analysis-ready information.

The project covers:

- Designing a modern data warehouse using Medallion Architecture.
- Building ETL pipelines to extract, transform, and load data.
- Cleaning and standardizing raw datasets.
- Integrating CRM and ERP data into a unified data model.
- Creating fact and dimension tables using Star Schema.
- Performing SQL-based analysis to generate business insights.

## 🏗️ Data Architecture

The project follows the **Medallion Architecture**, consisting of three layers:

- **Bronze Layer:** Stores raw data directly from CRM and ERP source files without modifications.
- **Silver Layer:** Cleans, standardizes, and transforms data to improve quality and consistency.
- **Gold Layer:** Contains business-ready data modeled into fact and dimension tables for analytical reporting.

## 📂 Repository Structure

```text
sql-data-warehouse-project/
│
├── 00_setup/               # Database setup instructions
│
├── 01_datasets/            # Source CSV files
│   ├── source_crm/         # CRM datasets
│   └── source_erp/         # ERP datasets
│
├── 02_docs/                # Project documentation
│
├── 03_scripts/             # SQL scripts
│   ├── init_database.sql   # Database initialization
│   ├── bronze/             # Raw data ingestion
│   ├── silver/             # Data cleansing and transformation
│   └── gold/               # Analytical data modeling
│
└── 04_tests/               # Data quality checks
```

## ⚙️ Technologies Used

- **Microsoft SQL Server** – Database management and data warehousing.
- **SQL** – Data extraction, transformation, loading, and analysis.
- **SQL Server Management Studio (SSMS)** – Database development and management.
- **Git & GitHub** – Version control and project management.
- **Draw.io** – Data architecture and modeling diagrams.

## 🚀 Project Requirements

### 1. Data Warehouse Development

- Import data from CRM and ERP systems using CSV files.
- Identify and resolve data quality issues.
- Transform and integrate data from multiple sources.
- Develop a centralized data warehouse using Bronze, Silver, and Gold layers.
- Create analytical data models using fact and dimension tables.

### 2. Data Analytics and Reporting (Power BI)

Perform SQL-based analysis to generate insights into:

- **Customer Behavior:** Understand customer activity and purchasing patterns.
- **Product Performance:** Evaluate product sales and performance.
- **Sales Trends:** Analyze sales performance and identify business trends.

## 🔄 Data Pipeline

The overall data processing workflow:

1. Extract raw data from CRM and ERP source files.
2. Load source data into the Bronze layer.
3. Clean and transform data in the Silver layer.
4. Integrate and model data in the Gold layer.
5. Perform SQL analytics to generate meaningful business insights.

## 🎯 Project Objectives

- Build practical data engineering skills.
- Understand modern data warehouse architecture.
- Gain hands-on experience with SQL Server and ETL processes.
- Apply dimensional modeling techniques.
- Develop analytical skills through real-world business scenarios.

## 👨‍💻 Author

**Farhan Irfan Ansari**

BSc Artificial Intelligence and Machine Learning Student at TATA INSTITUTE OF SOCIAL SCIENCES

[GitHub](https://github.com/farhan696912)

## 📜 License

This project is licensed under the MIT License.
