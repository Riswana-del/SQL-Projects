--Create Tables:

--Supplier Table

CREATE TABLE supplier(
supplier_id INT PRIMARY KEY,
supplier_name VARCHAR (60),
city VARCHAR(40)
)

--Products Table

CREATE TABLE products(
product_id INT PRIMARY KEY,
product_name VARCHAR(60),
category VARCHAR(80),
price NUMERIC(10,2)
)

SELECT * FROM public.supplier
SELECT * FROM public.products

--Inventory Table

CREATE TABLE Inventory(
inventory_id INT PRIMARY KEY,
product_id INT,
supplier_id INT,
stock_quantity INT, 
FOREIGN KEY (product_id) REFERENCES products(product_id),
FOREIGN KEY (supplier_id) REFERENCES supplier(supplier_id)
)

--Insert Records(Supplier)

INSERT INTO public.supplier VALUES
(1,'ABC Traders','Mumbai'),
(2,'Global supplies','Delhi'),
(3,'Tech Distributors','Bangalore'),
(4,'FreshMart','Chennai'),
(5,'QuickWholesale','Hyderabad')

SELECT * FROM public.supplier

--Insert Records (Products)

INSERT INTO public.products VALUES
(101,'Laptop','Electronics',55000),
(102,'Mouse','Electronics',500),
(103,'Keyboard','Electronics',1200),
(104,'Monitor','Electronics',15000),
(105,'Printer','Electronics',18000)

SELECT * FROM public.products

--Insert Inventory Records

INSERT INTO Inventory VALUES 
(1,101,1,10),
(2,102,1,0),
(3,103,2,25),
(4,104,2,5),
(5,105,3,0),
(6,101,3,8),
(7,102,4,50),
(8,103,4,0),
(9,104,5,12),
(10,105,5,7);

SELECT * FROM public.inventory

--Retrieve Products That Are Out of Stock

SELECT p.product_name, i.stock_quantity
FROM public.inventory i 
JOIN public.products p
ON i.product_id = p.product_id 
WHERE i.stock_quantity = 0;

--Display Supplier-wise Product Availability

SELECT
    s.supplier_name,
    p.product_name,
    i.stock_quantity
FROM public.inventory i 
JOIN public.supplier s
ON i.supplier_id = s.supplier_id
JOIN public.products p
ON i.product_id = p.product_id
ORDER BY s.supplier_name;

