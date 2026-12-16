# Banking Credit Risk & Loan Default Analysis

## Project Overview

The **Banking Credit Risk & Loan Default Analysis** project focuses on analyzing customer loan data to identify default patterns, understand customer risk profiles, and generate meaningful business insights.

The project follows an end-to-end data analytics workflow using Python, Microsoft SQL Server, and Power BI. It transforms raw credit risk data into a cleaned analytical dataset, performs SQL-based analysis, and presents key findings through an interactive Power BI dashboard.

## Project Objectives

- Analyze customer loan information and repayment behaviour.
- Identify patterns associated with loan defaults.
- Evaluate default rates across loan grades and interest rate categories.
- Analyze the relationship between employment status, loan purpose, and loan defaults.
- Understand customer income-risk categories.
- Develop an interactive dashboard to support data-driven credit risk assessment.

## Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data cleaning, preprocessing and EDA |
| Pandas & NumPy | Data manipulation and analysis |
| SQL Server | Database management and SQL analysis |
| Microsoft SSMS | SQL querying and database operations |
| Power BI Desktop | Interactive dashboard development |
| DAX | KPI calculations and measures |
| GitHub | Project documentation and version control |

## Dataset Information

- **Dataset:** Credit Risk Dataset
- **Source:** Kaggle (Lao Tse)
- **Original Records:** 32,581
- **Cleaned Records:** 32,409
- **Original Features:** 12

### Important Dataset Columns

| Column | Description |
|---|---|
| person_age | Customer age |
| person_income | Annual customer income |
| person_home_ownership | Home ownership status |
| person_emp_length | Employment length in years |
| loan_intent | Purpose of the loan |
| loan_grade | Loan credit grade |
| loan_amnt | Loan amount |
| loan_int_rate | Loan interest rate |
| loan_status | Loan default status |
| loan_percent_income | Loan amount as a percentage of income |
| cb_person_default_on_file | Historical default indicator |
| cb_person_cred_hist_length | Credit history length |

## Project Workflow

### 1. Data Cleaning & Exploratory Data Analysis (Python)

- Imported and explored the original credit risk dataset.
- Examined data quality and missing values.
- Performed data cleaning and preprocessing.
- Prepared the cleaned dataset for SQL-based analysis.

### 2. SQL Server & Data Analysis

- Created the `Banking_Credit_Risk` database.
- Imported the cleaned dataset into SQL Server.
- Created the `banking_credit_risk_cleaned` table.
- Performed SQL-based analysis to investigate loan defaults and customer risk patterns.
- Analyzed default rates across different customer and loan categories.

### 3. Power BI Dashboard Development

Connected Power BI Desktop directly to the SQL Server database and developed an interactive credit risk dashboard.

**Key Performance Indicators (KPIs)**

- Total Customers
- Total Loan Amount (USD)
- Default Customers
- Default Rate (%)

**Dashboard Visualizations**

1. Default Rate by Loan Grade
2. Default Rate by Interest Category
3. Default Rate by Employment Status
4. Default Rate by Loan Purpose
5. Default Rate by Customer Income Risk

**Interactive Filters (Slicers)**

- Loan Grade
- Loan Purpose
- Income Risk Category

The dashboard allows users to interactively filter customer and loan segments to explore credit risk patterns.

## Dashboard Preview

<img width="1340" height="752" alt="Power BI Working Dashboard Screenshot 1" src="https://github.com/user-attachments/assets/7a416a29-3d1e-4ed2-ba69-0f53f7599fa3" />


## Key Business Questions Addressed

- Which loan grades have higher default rates?
- How does interest rate category relate to loan defaults?
- Does employment length show differences in default behaviour?
- Which loan purposes have higher default rates?
- How does customer income-risk category relate to loan defaults?
- How can customer loan segments be explored interactively?

## Repository Contents

The repository contains the project resources, including the relevant Python analysis files, SQL scripts, Power BI dashboard, and dashboard screenshots.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, combining Python-based data preparation, SQL Server data analysis, and interactive Power BI visualization.

It provides a structured approach to understanding credit risk patterns and exploring loan default behaviour through data-driven insights.

---

**Project Domain:** Banking & Financial Analytics | Credit Risk Analysis

**Author:** Divyadarshan Srivastava
