# Retail Sales Analysis – SQL Project

## Project Overview

This project focuses on analyzing retail sales data using PostgreSQL. It covers data quality validation, query performance optimization, sales trend analysis, and the calculation of key business metrics to support data-driven decision-making.

## Objectives

- Import and validate retail sales data.
- Identify duplicate records and check for NULL values.
- Improve query performance using indexes.
- Calculate total revenue and average order value.
- Analyze monthly sales trends.
- Generate key sales metrics for dashboard reporting.

## Tools & Technologies

- PostgreSQL
- SQL

## Dataset

- **Table Name:** `retail_sales`
- **Data:** Transaction details, customer information, product categories, quantities, prices, and sales amounts.
- **Source:** CSV dataset.

## SQL Concepts Used

- CREATE TABLE and COPY
- COUNT() and COUNT(DISTINCT)
- NULL Validation using FILTER
- COALESCE()
- CREATE INDEX
- EXPLAIN ANALYZE
- SUM() and AVG()
- ROUND()
- DATE_TRUNC()
- GROUP BY and ORDER BY

## Project Files

- `Retail_Sales.sql` – SQL script for data import, validation, indexing, performance analysis, and sales reporting.

## Key Insights

- Validated transaction records for duplicates and NULL values.
- Created indexes on transaction ID and customer ID to support query performance.
- Calculated total sales revenue and average order value.
- Analyzed monthly sales performance to identify high- and low-performing months.
- Generated business KPIs, including total transactions, customers, revenue, average order value, and items sold.

## Author

Riswana M N