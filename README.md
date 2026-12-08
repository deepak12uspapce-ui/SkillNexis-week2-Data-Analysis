# SkillNexis Week 2 – Data Analysis

This repository contains solutions prepared from the two supplied Week 2 assignment PDFs.

## Contents

- `notebooks/SkillNexis_Week2_Python_Data_Analysis.ipynb` – answers the five Python practice questions using Pandas and NumPy.
- `data/sales_data.csv` – small sample CSV used by the notebook. It deliberately contains missing values and a duplicate row to demonstrate cleaning.
- `sql/week2_sql_answers.sql` – SQL examples covering the topics and assignment in the Week 2 SQL PDF.

## Python practice questions covered

1. Load a CSV file using Pandas and display basic information.
2. Handle missing values and duplicates using Pandas.
3. Group data by category and find total revenue.
4. Sort data by multiple columns using Python.
5. Create a correlation matrix for numerical columns.

## SQL topics and assignment covered

- `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`
- `SUM`, `AVG`, `COUNT`
- INNER JOIN and LEFT JOIN
- Subqueries
- CASE statements
- Queries to identify top customers and calculate average order values

## How to run the Python notebook

1. Open [Google Colab](https://colab.research.google.com/).
2. Choose **File → Upload notebook** and select the `.ipynb` file.
3. Run the cells in order.
4. When the CSV upload cell runs, upload `sales_data.csv` from the `data` folder.

## Important notes

- The assignment PDFs do not provide a specific CSV dataset or a database schema. Therefore, this submission includes a clearly labelled sample sales dataset and sample `Customers` and `Orders` tables so the practice questions and SQL queries can be demonstrated.
- Replace the sample CSV or sample SQL tables with the dataset/database specified by your mentor if one is provided.
- SQL uses SQLite-compatible syntax. `LIMIT` is used to return the top three customers; other database systems may use a different top-N syntax.
- Review the code and run it in Google Colab or an SQL environment before submitting.
