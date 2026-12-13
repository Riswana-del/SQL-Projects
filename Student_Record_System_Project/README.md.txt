# Student Record Management System – SQL Project

## Project Overview

This project focuses on managing student information, academic grades, and attendance records using PostgreSQL. It demonstrates relational database management and SQL operations for maintaining student records and retrieving academic information.

## Objectives

- Create related tables for students, grades, and attendance.
- Establish relationships using primary and foreign keys.
- Update student marks and grades based on exam results.
- Remove records associated with inactive students.
- Identify students with attendance below 75%.

## Tools & Technologies

- PostgreSQL
- SQL

## Dataset

The project consists of three related tables:

- **Students:** Student ID, name, department, and status.
- **Grade:** Grade ID, student ID, subject, marks, and grade.
- **Attendance:** Attendance ID, student ID, total classes, attended classes, and attendance percentage.

## SQL Concepts Used

- CREATE TABLE
- INSERT INTO
- Primary Keys and Foreign Keys
- SELECT
- UPDATE
- DELETE
- INNER JOIN
- WHERE conditions

## Project Files

- `Student_Record_System.sql` – SQL script for table creation, data insertion, record updates, deletions, and attendance analysis.

## Key Insights

- Managed student, grade, and attendance information across related tables.
- Updated examination marks and grades for individual students.
- Removed inactive student records and their associated grade and attendance records.
- Retrieved students with attendance below 75% using JOIN operations and filtering.

## Author

Riswana M N