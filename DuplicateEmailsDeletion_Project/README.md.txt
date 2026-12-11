# Duplicate Emails Deletion – SQL Project

## Project Overview

This project demonstrates how to identify and remove duplicate email records from an `Emails` table using SQL. It ensures that only one record per unique email address is retained, keeping the record with the lowest ID.

## Objectives

- Identify duplicate email addresses.
- Count duplicate occurrences.
- Remove redundant records while retaining one original record.
- Maintain data accuracy and consistency.

## Tools & Technologies

- PostgreSQL
- SQL

## Dataset

- **Table Name:** `Emails`
- **Columns:** `id`, `name`, `email`, `phone`
- **Records:** 6 sample records containing duplicate email addresses.

## SQL Concepts Used

- CREATE TABLE
- INSERT INTO
- SELECT
- GROUP BY and HAVING
- COUNT()
- DELETE USING (Self-Join)
- WHERE conditions
- ORDER BY

## Project Files

- `Delete_duplicate_emails.sql` – SQL script for table creation, data insertion, duplicate identification, deletion, and final verification.

## Key Insights

- Identified duplicate email addresses using `GROUP BY` and `HAVING`.
- Used `COUNT()` to determine duplicate occurrences.
- Applied a self-join with `DELETE USING` to remove duplicate records.
- Retained the record with the lowest ID for each unique email address.

## Author

Riswana M N