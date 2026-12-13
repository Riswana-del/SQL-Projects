# Ride Cancellation Rate Analysis – SQL Project

## Project Overview

This project focuses on analyzing ride cancellation rates using PostgreSQL. It calculates daily cancellation rates for trips involving non-banned clients, helping evaluate ride completion and cancellation patterns.

## Objectives

- Create tables for trips and users.
- Analyze trip statuses and cancellation records.
- Exclude banned clients from the analysis.
- Calculate daily ride cancellation rates.
- Summarize cancellation trends by date.

## Tools & Technologies

- PostgreSQL
- SQL

## Dataset

The project uses two tables:

- **Trips:** Trip ID, client ID, driver ID, city ID, status, and request date.
- **Users:** User ID, banned status, and user role.

## SQL Concepts Used

- CREATE TABLE
- INSERT INTO
- INNER JOIN
- WHERE
- CASE WHEN
- SUM() and COUNT()
- GROUP BY and ORDER BY
- ROUND()
- Type Casting (::NUMERIC)

## Project Files

- `Ride_Cancellation_Rate.sql` – SQL script for table creation, data insertion, and daily ride cancellation rate analysis.

## Key Insights

- Calculated daily cancellation rates for non-banned clients.
- Identified cancelled trips using conditional logic.
- Excluded banned clients through table filtering.
- Aggregated cancellation data by request date.

## Author

Riswana M N