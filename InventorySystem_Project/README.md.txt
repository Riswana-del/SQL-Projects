# Inventory Management System – SQL Project

## Project Overview

This project focuses on managing product, supplier, and inventory data using PostgreSQL. It demonstrates relational database design and SQL queries to identify out-of-stock products and analyze product availability across suppliers.

## Objectives

- Create related tables for suppliers, products, and inventory.
- Establish relationships between tables using foreign keys.
- Retrieve products that are out of stock.
- Analyze supplier-wise product availability.
- Organize inventory information for better visibility.

## Tools & Technologies

- PostgreSQL
- SQL

## Dataset

The project consists of three related tables:

- **Supplier:** Supplier ID, supplier name, and city.
- **Products:** Product ID, product name, category, and price.
- **Inventory:** Inventory ID, product ID, supplier ID, and stock quantity.

## SQL Concepts Used

- CREATE TABLE
- INSERT INTO
- Primary Keys and Foreign Keys
- SELECT
- INNER JOIN
- Multiple Table JOINs
- WHERE
- ORDER BY

## Project Files

- `Inventory_System.sql` – SQL script for creating tables, inserting records, establishing relationships, and retrieving inventory information.

## Key Insights

- Identified products with zero available stock.
- Retrieved product availability details for each supplier.
- Combined information from three related tables using JOIN operations.
- Demonstrated relational database management through primary and foreign key constraints.

## Author

Riswana M N