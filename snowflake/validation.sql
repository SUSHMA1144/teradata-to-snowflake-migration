TERADATA RESULTS

SELECT COUNT(*) FROM customers; 

 *** Query completed. One row found. One column returned. 
 *** Total elapsed time was 1 second.

   Count(*)
-----------
       3653

SELECT COUNT(*) FROM products;

 *** Query completed. One row found. One column returned. 
 *** Total elapsed time was 1 second.

   Count(*)
-----------
         50

SELECT COUNT(*) FROM orders;

 *** Query completed. One row found. One column returned. 
 *** Total elapsed time was 1 second.

   Count(*)
-----------
      36530

SELECT COUNT(*) AS cnt, SUM(total_amount) AS total, MIN(order_date) AS 
min_dt, 
MAX(order_date) AS max_dt, COUNT(DISTINCT customer_id) AS cust 
FROM orders;

 *** Query completed. One row found. 5 columns returned. 
 *** Total elapsed time was 1 second.

        cnt           total    min_dt    max_dt         cust
-----------  --------------  --------  --------  -----------
      36530      9490780.00  15/01/01  24/12/31         3650


SELECT status, COUNT(*) AS cnt, SUM(total_amount) AS total 
FROM orders GROUP BY status ORDER BY status;

 *** Query completed. 3 rows found. 3 columns returned. 
 *** Total elapsed time was 1 second.

status                        cnt           total
--------------------  -----------  --------------
CANCELLED                   12177      3163763.50
PENDING                     12176      3163576.00
SHIPPED                     12177      3163440.50

SELECT SUM(CASE WHEN email IS NULL THEN 1 ELSE 0 END) AS null_emails, 
SUM(customer_id) AS id_checksum 
FROM customers;

 *** Query completed. One row found. 2 columns returned. 
 *** Total elapsed time was 1 second.

null_emails  id_checksum
-----------  -----------
          0      6674031

 BTEQ -- Enter your SQL request or BTEQ command: 
SELECT * FROM orders WHERE order_id IN (1, 500, 36500) ORDER BY order_id;

 *** Query completed. 3 rows found. 5 columns returned. 
 *** Total elapsed time was 1 second.

   order_id  customer_id  order_date  status                  total_amount
-----------  -----------  ----------  --------------------  --------------
          1            2    15/01/01  CANCELLED                      11.50
        500          501    15/02/19  SHIPPED                        10.50
      36500            1    24/12/28  SHIPPED                        10.50

SNOWFLAKE 
 
SELECT COUNT(*) FROM customers;  3653 
SELECT COUNT(*) FROM products;   50
SELECT COUNT(*) FROM orders;   36530

SELECT COUNT(*) AS cnt, SUM(total_amount) AS total, MIN(order_date) AS 
min_dt, 
MAX(order_date) AS max_dt, COUNT(DISTINCT customer_id) AS cust 
FROM orders;

CNT       TOTAL        MIN_DT          MAX_DT            CUST      

36530    9490780.00    2015-01-01      2024-12-31       3650


SELECT status, COUNT(*) AS cnt, SUM(total_amount) AS total 
FROM orders GROUP BY status ORDER BY status; 


status         cnt          total
 
CANCELLED     12177        3163763.50
PENDING       12176        3163576.00
SHIPPED       12177        3163440.50


SELECT SUM(CASE WHEN email IS NULL THEN 1 ELSE 0 END) AS null_emails, 
SUM(customer_id) AS id_checksum 
FROM customers; 

NULL_EMAILS      ID_CHECKSUM

0                  6674031

SELECT * FROM orders WHERE order_id IN (1, 500, 36500) ORDER BY order_id;

order_id     customer_id       order_date         status       total_amount
 
1             2                2015-01-01        CANCELLED       11.50    
500           501              2015-02-19        SHIPPED         10.50
36500         1                2024-12-28        SHIPPED         10.50