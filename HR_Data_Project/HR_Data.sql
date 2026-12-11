-- Create Table


CREATE TABLE sales_transactions (
    row_id INTEGER PRIMARY KEY,
    order_id VARCHAR(100),
    order_date TIMESTAMP,
    ship_date TIMESTAMP,
    ship_mode VARCHAR(100),
    customer_id VARCHAR(100),
    customer_name VARCHAR(100),
    segment VARCHAR(100),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(100),
    region VARCHAR(100),
    product_id VARCHAR(100),
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name VARCHAR(300),
    sales NUMERIC(15,2),
    quantity INTEGER,
    discount NUMERIC(15,2),
    profit NUMERIC(15,2)

);

SELECT * FROM public.sales_transactions

--Import data


COPY sales_transactions
FROM 'C:/Sample - Superstore.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ',',
    ENCODING 'WIN1252'
);

SELECT COUNT(*)
FROM sales_transactions;

--Display all sales transactions.
SELECT  * FROM public.sales_transactions

--Filter sales above a certain amount.
SELECT * FROM public.sales_transactions WHERE sales > 1200;

--Sort sales by date and total value.
SELECT * FROM public.sales_transactions
ORDER BY order_date DESC, sales DESC;

--Retrieve Sales Made by Pete Kriz.
SELECT * FROM public.sales_transactions
WHERE customer_name = 'Pete Kriz';

--Identify Top 5 Most Expensive Transactions.
SELECT * FROM public.sales_transactions 
ORDER BY sales DESC
LIMIT 5;

