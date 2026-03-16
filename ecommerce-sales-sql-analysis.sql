CREATE DATABASE Online_;

USE Online_; 

SELECT * FROM online_retail;

-- 1. Basic Data Exploration
-- 1.1 Display the first 10 rows of the dataset.
SELECT * FROM online_retail LIMIT 10;

-- 1.2 Find the total number of records in the table.
SELECT COUNT(*) FROM online_retail ;

-- 1.3 Show all distinct countries in the dataset.
SELECT DISTINCT Country AS distinct_countries FROM online_retail;

-- 1.4 Count the number of unique customers.
SELECT COUNT(DISTINCT CustomerID) AS unique_customers  FROM online_retail;

-- 2. Data Cleaning Checks
-- 2.1 Find rows where CustomerID is NULL.
SELECT * FROM online_retail
WHERE InvoiceNo IS NULL OR StockCode IS NULL OR Descript IS NULL OR 
Quantity IS NULL OR InvoiceDate IS NULL OR UnitPrice IS NULL OR CustomerID IS NULL OR Country IS NULL;

-- 2.2 Find transactions where Quantity is negative (product returns).
SELECT * FROM online_retail WHERE Quantity < 0;

-- 2.3 Count how many rows have missing descriptions.
SELECT COUNT(*) FROM online_retail WHERE Descript IS NULL;

-- 3. Sales Overview
-- 3.1 Calculate the total revenue.
SELECT ROUND(SUM(Quantity * UnitPrice),2) AS Total_revenue FROM online_retail;

-- 3.2 Calculate the average order value.
SELECT ROUND(AVG(Quantity * UnitPrice),2)  FROM online_retail;

-- 3.3 Find the total number of orders.
SELECT COUNT(DISTINCT InvoiceNo) AS  total_number_of_orders FROM online_retail;

-- 4. Product Analysis
-- 4.1 Find the top 10 most sold products by quantity.
SELECT Descript, SUM(Quantity) AS total_quantity FROM online_retail 
GROUP BY Descript ORDER BY total_quantity DESC LIMIT 10;

-- 4.2 Find the top 10 products by revenue.
SELECT Descript, ROUND(SUM(Quantity * UnitPrice ),2) AS revenue FROM online_retail
GROUP BY Descript ORDER BY revenue DESC LIMIT 10;

-- 4.3 Identify products with the lowest sales.
SELECT Descript,SUM(Quantity) AS lowest_sales  FROM online_retail
GROUP BY Descript ORDER BY lowest_sales ASC LIMIT 10;

-- 5. Customer Analysis
-- 5.1 Find the top 10 customers by total spending.
SELECT CustomerID, ROUND(SUM(Quantity * UnitPrice),2)  AS total_spending FROM online_retail 
GROUP BY CustomerID ORDER BY total_spending DESC LIMIT 10;

-- 5.2 Count how many orders each customer made.
SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS orders FROM online_retail 
GROUP BY CustomerID ORDER BY orders DESC;

-- 5.3 Identify customers who made only one purchase.
SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS orders FROM online_retail 
GROUP BY CustomerID HAVING orders=1 ;

-- 6. Country Analysis
-- 6.1 Calculate total revenue by country.
SELECT Country, ROUND(SUM(Quantity * UnitPrice),2) AS revenue FROM online_retail 
GROUP BY Country;

-- 6.2 Find the country with the highest number of orders.
SELECT Country, COUNT(DISTINCT InvoiceNo) AS orders FROM online_retail 
GROUP BY Country ORDER BY orders DESC LIMIT 1;

-- 6.3 Find the top 5 countries by revenue.
SELECT Country, ROUND(SUM(Quantity * UnitPrice),2) AS revenue FROM online_retail 
GROUP BY Country ORDER BY revenue DESC LIMIT 5;


