# HR Data Analysis – SQL Project

## Project Overview

This project focuses on analyzing employee and salary data using PostgreSQL. It explores company-wide and department-wise salary trends, ranks departments based on average salary, and identifies departments with salaries above the company average.

## Objectives

- Create and import an HR dataset into PostgreSQL.
- Check employee record uniqueness.
- Analyze overall salary statistics.
- Compare salary distribution across departments.
- Rank departments based on average salary.
- Identify departments with above-average salaries.

## Tools & Technologies

- PostgreSQL
- SQL

## Dataset

- **Table Name:** `hr_data`
- **Data:** Employee information, salary details, department, employment status, performance scores, and other HR attributes.
- **Source:** HR sample dataset imported from CSV.

## SQL Concepts Used

- CREATE TABLE and COPY
- SELECT
- COUNT() and DISTINCT
- MAX(), MIN(), AVG(), ROUND()
- GROUP BY and ORDER BY
- Window Functions – RANK()
- HAVING
- Subqueries

## Project Files

- `HR_Data.sql` – SQL script for table creation, data import, data validation, and HR salary analysis.

## Key Insights

- Checked total employee records against unique employee IDs.
- Calculated the company's highest, lowest, and average salaries.
- Compared salary statistics across departments.
- Ranked departments according to average salary.
- Identified departments with average salaries above the company-wide average.

## Author

Riswana M N