# ecommerce-sales-sql-analysis
## Project Overview

This project analyzes an online retail dataset using SQL to identify sales trends, customer behavior, and product performance.
The objective is to practice SQL data analysis techniques and extract useful business insights from transactional data.

This project demonstrates common SQL operations such as:
- Database Setup
- Data exploration
- Data cleaning
- Aggregation and grouping
- Revenue analysis
- Customer behavior analysis

The dataset contains transactional records from an online retail store including product details, order information, and customer data.

## Project Steps
### 1. Database Setup:

- Before beginning the analysis, a dedicated database environment was created to store and manage the dataset. Creating a separate database helps organize the project and ensures that all queries are executed within a controlled workspace.

- This step involved preparing the SQL environment, creating a database, and selecting that database for the analysis process.

- Tasks Performed:

**1.1 Created a new database for the project**:

A new database was created to store the dataset and keep the project isolated from other databases. This helps maintain a clean and organized environment for performing analysis.
```sql
CREATE DATABASE Online_;
```

**1.2 Selected the database for analysis**:

After creating the database, it was selected as the active working database. This allows all subsequent SQL queries to run within the project environment.
```sql
USE Online_;
```

**1.3 Imported the dataset into a table**:

The e-commerce dataset was then imported into a SQL table. This table contains transaction-level data including order information, product details, pricing, and customer information. Importing the dataset into a table allows SQL queries to be executed efficiently for analysis.
```sql
SELECT * FROM online_retail;
```

### 2. Data Exploration

- After setting up the database, the next step was to explore the dataset to understand its structure and content. Data exploration helps analysts become familiar with the available columns, identify potential issues, and determine what type of analysis can be performed.

- During this stage, the dataset was inspected to determine the number of records, available countries, and the number of unique customers present in the dataset.

- Tasks Performed:

**2.1 Display the first 10 rows of the dataset**:

This query was used to view a small sample of the dataset. Examining the first few rows helps confirm that the dataset was imported correctly and allows us to understand the format of each column.
```sql
SELECT *FROM online_retail
LIMIT 10;
```

**2.2 Find the total number of records in the table**:

Counting the total number of rows provides an overview of the dataset size. This helps understand the scale of the dataset and the volume of transactions available for analysis.
```sql
SELECT COUNT(*)FROM online_retail ;
```

**2.3 Show all distinct countries in the dataset**:

This query identifies the different countries where customers are located. Understanding geographic distribution helps later in analyzing sales by country.
```sql
SELECT COUNT(DISTINCT CustomerID)
AS unique_customers FROM online_retail;
```

### 3. Data Cleaning Checks

- Before performing deeper analysis, it is important to check the dataset for potential data quality issues. Real-world datasets often contain missing values, incorrect entries, or anomalies that can affect analysis results.

- In this step, the dataset was checked for NULL values, missing product descriptions, and negative quantities that represent returned products.

- Tasks Performed: 

**3.1 Find rows where CustomerID is NULL**:

Some transactions may not contain a valid customer ID. Identifying these rows helps determine whether missing customer information might affect customer analysis.
```sql
SELECT * FROM online_retail
WHERE InvoiceNo IS NULL OR StockCode IS NULL OR Descript IS NULL OR Quantity IS NULL OR
InvoiceDate IS NULL OR UnitPrice IS NULL OR CustomerID IS NULL OR Country IS NULL;
```
**3.2 Find transactions where Quantity is negative (product returns)**:

Negative quantities usually represent product returns or refunds. Identifying these transactions helps analysts understand potential adjustments to revenue calculations.
```sql
SELECT * FROM online_retail WHERE Quantity < 0;
```
**3.3 Count how many rows have missing descriptions**:

Product descriptions are important for product-level analysis. This step checks whether any product entries are missing descriptions.
```sql
SELECT COUNT(*) FROM online_retail WHERE Descript IS NULL;
```

### 4. Sales Overview

- Once the dataset was explored and basic cleaning checks were performed, overall sales performance metrics were calculated. These metrics provide a high-level understanding of the business performance represented in the dataset.

- This section focuses on measuring total revenue, average order values, and the number of orders processed.

- Tasks Performed:

**4.1 Calculate the total revenue**:

Total revenue is calculated by multiplying the quantity of products sold by their unit price and summing the result across all transactions.
```sql
SELECT ROUND(SUM(Quantity * UnitPrice),2) AS Total_revenue FROM online_retail;
```

**4.2 Calculate the average order value**:

Average order value provides an estimate of how much customers typically spend per transaction.
```sql
SELECT ROUND(AVG(Quantity * UnitPrice),2)  FROM online_retail;
```

**4.3 Find the total number of orders**:

Orders are counted using the invoice number, which represents a unique purchase transaction.
```sql
SELECT COUNT(DISTINCT InvoiceNo) AS  total_number_of_orders FROM online_retail;
```

### 5. Product Analysis

- In this step, product-level analysis was performed to determine which products contribute most to sales and which products perform poorly. Understanding product performance can help businesses identify popular products and potential areas for improvement.

- Tasks Performed:

**5.1 Find the top 10 most sold products by quantity**:

This analysis identifies the products with the highest sales volume.
```sql
SELECT Descript, SUM(Quantity) AS total_quantity FROM online_retail 
GROUP BY Descript ORDER BY total_quantity DESC LIMIT 10;
```

**5.2 Find the top 10 products by revenue**:

This query calculates the total revenue generated by each product and ranks them from highest to lowest.
```sql
SELECT Descript, ROUND(SUM(Quantity * UnitPrice ),2) AS revenue FROM online_retail
GROUP BY Descript ORDER BY revenue DESC LIMIT 10;
```

**5.3 Identify products with the lowest sales**:

This step identifies products that have the lowest sales volume, which may indicate low demand.
```sql
SELECT Descript,SUM(Quantity) AS lowest_sales  FROM online_retail
GROUP BY Descript ORDER BY lowest_sales ASC LIMIT 10;
```

### 6. Customer Analysis

- Customer analysis focuses on understanding customer purchasing behavior. Identifying high-value customers and understanding purchasing patterns can help businesses improve customer engagement and marketing strategies.

- Tasks Performed:

**6.1 Find the top 10 customers by total spending**:

This query identifies customers who generated the highest revenue.
```sql 
SELECT CustomerID, ROUND(SUM(Quantity * UnitPrice),2)  AS total_spending FROM online_retail 
GROUP BY CustomerID ORDER BY total_spending DESC LIMIT 10;
```

**6.2 Count how many orders each customer made**:

This analysis helps determine which customers are frequent buyers.
```sql 
SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS orders FROM online_retail 
GROUP BY CustomerID ORDER BY orders DESC;
```

**6.3 Identify customers who made only one purchase**:

Customers who purchased only once may represent one-time buyers or potential churn.
```sql
SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS orders FROM online_retail 
GROUP BY CustomerID HAVING orders=1 ;
```

### 7. Country Analysis

- In the final stage of the analysis, sales performance was evaluated across different countries. Geographic analysis helps businesses understand where their strongest markets are located.

- Tasks Performed:

**7.1 Calculate total revenue by country**:

This query calculates revenue generated from each country.
```sql
SELECT Country, ROUND(SUM(Quantity * UnitPrice),2) AS revenue FROM online_retail 
GROUP BY Country;
```

**7.2 Find the country with the highest number of orders**:

This analysis identifies which country places the most orders.
```sql
SELECT Country, COUNT(DISTINCT InvoiceNo) AS orders FROM online_retail 
GROUP BY Country ORDER BY orders DESC LIMIT 1;
```

**7.3 Find the top 5 countries by revenue**:

This query highlights the countries that generate the highest revenue for the business.
```sql
SELECT Country, ROUND(SUM(Quantity * UnitPrice),2) AS revenue FROM online_retail 
GROUP BY Country ORDER BY revenue DESC LIMIT 5;
```


## Tools Used

- SQL (MySQL)
- MySQL Workbench
- VS Code
- Microsoft Excel (for dataset preparation)


## Key SQL Concepts Demonstrated

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- COUNT()
- SUM()
- ROUND()
- LIMIT

## Key Insights

- A small number of products contribute significantly to total sales, indicating product demand concentration.

- A few customers generate a large portion of total revenue, highlighting the importance of high-value customers.

- Certain countries generate significantly higher sales volumes compared to others.

- Some transactions contain negative quantities, representing product returns that can impact revenue analysis.

## Learning Outcomes

- Through this project I practiced:

- Writing analytical SQL queries

- Performing exploratory data analysis using SQL

- Working with real transactional datasets

- Organizing a data analysis project for a portfolio

## Future Improvements

- Potential improvements for this project include:

- Adding time-based sales analysis

- Building visual dashboards using Power BI


##  Author

### Manjunadh K

Aspiring Data Analyst | SQL | Python | Data Analysis
