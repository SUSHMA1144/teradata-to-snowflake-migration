CREATE DATABASE retail_td FROM dbc AS PERM = 200000000; 
DATABASE retail_td; 
CREATE MULTISET TABLE customers ( 
customer_id INTEGER NOT NULL, 
first_name  VARCHAR(50), 
last_name   VARCHAR(50), 
email       VARCHAR(100), 
city        VARCHAR(50), 
signup_date DATE FORMAT 'YYYY-MM-DD' 
1 / 11
) PRIMARY INDEX (customer_id); 
CREATE MULTISET TABLE products ( 
product_id   INTEGER NOT NULL, 
product_name VARCHAR(100), 
category     VARCHAR(50), 
unit_price   DECIMAL(10,2) 
) UNIQUE PRIMARY INDEX (product_id); 
CREATE MULTISET TABLE orders ( 
order_id     INTEGER NOT NULL, 
customer_id  INTEGER, 
order_date   DATE, 
status       VARCHAR(20), 
total_amount DECIMAL(12,2) 
) PRIMARY INDEX (order_id);

Generate data (about 3,650 customers, 50 products, 36,500 orders) using sys_calendar as 
a row generator:

INSERT INTO customers 
SELECT n, 
'First' || CAST(n AS VARCHAR(10)), 
'Last'  || CAST(n AS VARCHAR(10)), 
'user' || CAST(n AS VARCHAR(10)) || '@example.com', 
CASE n MOD 4 WHEN 0 THEN 'Hyderabad' WHEN 1 THEN 'Mumbai' WHEN 2 THEN 
'Chennai' ELSE 'Pune' END, 
d 
FROM (SELECT ROW_NUMBER() OVER (ORDER BY calendar_date) AS n, calendar_date 
AS d 
FROM sys_calendar.calendar 
WHERE calendar_date BETWEEN DATE '2015-01-01' AND DATE '2024-12-31') t; 
INSERT INTO products 
SELECT n, 
'Product ' || CAST(n AS VARCHAR(10)), 
CASE n MOD 3 WHEN 0 THEN 'Electronics' WHEN 1 THEN 'Grocery' ELSE 
'Clothing' END, 
CAST(10 + (n MOD 40) * 2.5 AS DECIMAL(10,2)) 
FROM (SELECT ROW_NUMBER() OVER (ORDER BY calendar_date) AS n 
FROM sys_calendar.calendar 
WHERE calendar_date BETWEEN DATE '2020-01-01' AND DATE '2020-02-19') t; 
INSERT INTO orders 
SELECT (a.n - 1) * 10 + b.k, 
(((a.n - 1) * 10 + b.k) MOD 3650) + 1, 
2 / 11
a.d, 
CASE (a.n + b.k) MOD 3 WHEN 0 THEN 'SHIPPED' WHEN 1 THEN 'PENDING' ELSE 
'CANCELLED' END, 
CAST((((a.n - 1) * 10 + b.k) MOD 500) + 10.5 AS DECIMAL(12,2)) 
FROM (SELECT ROW_NUMBER() OVER (ORDER BY calendar_date) AS n, calendar_date 
AS d 
FROM sys_calendar.calendar 
WHERE calendar_date BETWEEN DATE '2015-01-01' AND DATE '2024-12-31') a 
CROSS JOIN 
(SELECT ROW_NUMBER() OVER (ORDER BY calendar_date) AS k 
FROM sys_calendar.calendar 
WHERE calendar_date BETWEEN DATE '2020-01-01' AND DATE '2020-01-10') b; 
SELECT COUNT(*) FROM customers; 
SELECT COUNT(*) FROM products; 
SELECT COUNT(*) FROM orders;