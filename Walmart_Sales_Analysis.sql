CREATE DATABASE IF NOT EXISTS salesDataWalmart;

CREATE TABLE IF NOT EXISTS sales(
    invoice_id VARCHAR(30) NOT NULL PRIMARY KEY,
    branch VARCHAR(5) NOT NULL,
    city VARCHAR(30) NOT NULL,
    customer_type VARCHAR(30) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    product_line VARCHAR(100) NOT NULL,
    unit_price Decimal(10,2) NOT NULL,
    quantity INT NOT NULL,
    VAT FLOAT(6,4) NOT NULL,
    total DECIMAL(12,4) NOT NULL,
    date DATETIME NOT NULL,
    time TIME NOT NULL,
    payment_Method  VARCHAR(15) NOT NULL,
    cogs DECIMAL(10,2) NOT NULL,
    gross_margin_pct FLOAT(11,9),
    gross_income DECIMAL(12,4) NOT NULL,
    rating FLOAT(2,1)
);


-- -------------------------------------------------------------------------------------
-- -----------------Feature Engineering ------------------------------------------------

-- time_of_delay

SELECT 
 time,
 ( CASE
    WHEN `time` BETWEEN "00:00:00" AND "12:00:00" THEN "Morning"
    WHEN `time` BETWEEN "12:01:00" AND "16:00:00" THEN "Afternoon"
    Else "Evening"
   END
 )AS time_of_date
 FROM sales;

ALTER TABLE  sales ADD COLUMN time_of_day VARCHAR(20);

UPDATE sales 
SET time_of_day = (
CASE
    WHEN `time` BETWEEN "00:00:00" AND "12:00:00" THEN "Morning"
    WHEN `time` BETWEEN "12:01:00" AND "16:00:00" THEN "Afternoon"
    Else "Evening"
END
);

-- day_name

SELECT 
   date,
   DAYNAME(date)
from sales;

ALTER TABLE sales  ADD COLUMN day_name VARCHAR(10);

UPDATE sales 
SET day_name  = DAYNAME(date);

-- month_name 

SELECT 
	date,
    MONTHNAME(date)
FROM sales;    

ALTER TABLE sales ADD COLUMN month_name VARCHAR(10);

UPDATE sales 
SET month_name  = MONTHNAME(date);

-- --------------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------------
-- --------------------------------------Generic ----------------------------------------

-- How many unique cities does the data have?
SELECT 
      DISTINCT city
From sales;      

SELECT 
      DISTINCT branch
From sales;  

-- ----------------------------------------------------------------------------------------
-- -----------------------------------Product ---------------------------------------------  

-- How  many unique product lines does the data have?
SELECT 
     count(DISTINCT  product_line)
from sales;     

-- What is the most popular payment method?
SELECT 
	payment_Method,
	count(payment_method) AS cnt
FROM sales
GROUP BY payment_Method
ORDER BY cnt DESC;   

-- What is the most selling product line?
SELECT * FROM SALES;
SELECT 
	product_line,
	count(product_line) AS cnt
FROM sales
GROUP BY product_line
ORDER BY cnt DESC;   

 -- What is the revenue by month?
SELECT 
month_name AS month,
SUM(total) AS total_revenue
FROM sales
Group by month_name
Order by total_revenue DESC ;

-- What month had the largest COGS(cost of goods sold)?
SELECT month_name AS month,
SUM(cogs) AS cogs
FROM sales 
GROUP BY month_name
ORDER BY cogs DESC;

-- What product line had the largest revenue?
SELECT 
product_line,
sum(total) as total_revenue
FROM sales
GROUP BY product_line
ORDER BY total_revenue DESC;

-- What is the city with the largest revenue?
SELECT 
branch,
city,
sum(total) as total_revenue
FROM sales
GROUP BY city,branch
ORDER BY total_revenue DESC;

-- What product line had the largest VAT?
SELECT 
product_line,
AVG(VAT) as Avg_tax
FROM sales
GROUP BY product_line
ORDER BY Avg_tax DESC;

-- Which branch sold more products than average product sold?
SELECT 
branch,
SUM(quantity) as qty
FROM sales 
GROUP BY branch
HAVING SUM(quantity) > (SELECT AVG(quantity) FROM sales);

-- What is the most common product line by gender?
SELECT gender,
product_line,
COUNT(gender) AS total_cnt
FROM sales
GROUP BY gender , product_line
ORDER BY  total_cnt DESC;

-- What is the average rating of each product line?
SELECT
Round(AVG(rating),2) as AVG_rating,
Product_line 
FROM sales
GROUP BY product_line
ORDER BY AVG_rating DESC;

