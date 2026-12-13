# User Reaction Analysis – SQL Project

## Project Overview
This project analyzes user engagement on social media posts using SQL. It examines likes, comments, and shares to understand post performance and user interaction patterns.

## Objectives
- Create tables to store posts and user reactions.
- Calculate likes, comments, and shares for a specific post.
- Analyze daily user activity and average reactions per user.
- Identify the three most engaging posts based on total reactions.

## Tools & Technologies
- PostgreSQL
- SQL

## Dataset
**Tables:** `posts`, `user_reactions`

| Table | Description |
|---|---|
| posts | Stores post IDs, content, and publication dates |
| user_reactions | Stores user IDs, post IDs, reaction types, and reaction dates |

The project uses five sample posts and twelve user reaction records.

## SQL Concepts Used
- CREATE TABLE
- PRIMARY KEY and FOREIGN KEY
- INSERT INTO
- SELECT
- INNER JOIN
- WHERE
- CASE WHEN
- SUM()
- COUNT()
- COUNT(DISTINCT)
- GROUP BY
- ORDER BY
- LIMIT
- ROUND()
- DATE()
- Type casting using ::NUMERIC

## Project Files
- `User_Reaction_Analysis.sql` – SQL queries for social media engagement analysis.

## Key Insights
- Calculated individual like, comment, and share counts for a selected post.
- Measured daily total reactions and distinct user participation.
- Calculated average reactions per user for each day.
- Identified the top three posts based on total reactions.

## Author

Riswana M N