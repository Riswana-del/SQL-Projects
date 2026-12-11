--Create Table Retail_Sales

CREATE TABLE retail_sales(
transaction_ID INT,
sales_date TIMESTAMP,
customer_ID VARCHAR(50),
gender VARCHAR(20),
age INT,
product_category VARCHAR(60),
quantity INT,
price_per_unit NUMERIC(10,2),
total_amount NUMERIC(10,2)
)

--Import Data

COPY retail_sales
FROM 'C:/retail_sales_dataset.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE
);

--Identify Duplicate Records

SELECT COUNT(*) AS total_rows,
COUNT(DISTINCT customer_id) AS unique_customers,
COUNT(DISTINCT transaction_id) AS unique_transaction_id
FROM public.retail_sales;

-- Output: No duplicates

--Handle NULL values using COALESCE()

SELECT 
COUNT(*) FILTER (WHERE gender IS NULL) AS gender_nulls,
COUNT(*) FILTER(WHERE sales_date IS NULL) AS date_nulls,
COUNT(*) FILTER(WHERE product_category IS NULL) AS category_nulls,
count(*) FILTER (WHERE quantity IS NULL) AS quantity_nulls,
COUNT(*) FILTER (WHERE price_per_unit IS NULL) AS unit_nulls,
COUNT(*) FILTER (WHERE total_amount IS NULL) AS amount_nulls,
COUNT(*) FILTER(WHERE age IS NULL) AS age_nulls
FROM public.retail_sales; 

--Output: No null values in the dataset

--Create indexes to improve query performance

CREATE INDEX idx_transaction_id
ON public.retail_sales(transaction_id);

CREATE INDEX idx_customer_id
ON public.retail_sales(customer_id);

--Compare query execution before and after indexing

EXPLAIN ANALYZE 
SELECT *
FROM public.retail_sales 
WHERE transaction_id=200;

--Calculate total sales revenue

SELECT SUM(total_amount) AS total_sales_revenue FROM public.retail_sales

--Find average order value

SELECT ROUND(AVG(total_amount),2) AS average_order_value FROM public.retail_sales

--Generate Monthly Sales Trends

SELECT
DATE_TRUNC('month', sales_date) AS MONTH,
SUM(total_amount) AS monthly_sales
FROM public.retail_sales
GROUP BY MONTH
ORDER BY MONTH;

--Identify months with highest and lowest sales

SELECT 
DATE_TRUNC('month',sales_date) AS MONTH,
SUM(total_amount) AS monthly_sales
FROM public.retail_sales
GROUP BY MONTH
ORDER BY monthly_sales DESC;

--Display sales summary suitable for a dashboard

SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(total_amount) AS total_revenue,
    ROUND(AVG(total_amount), 2) AS average_order_value,
    SUM(quantity) AS total_items_sold
FROM public.retail_sales;









