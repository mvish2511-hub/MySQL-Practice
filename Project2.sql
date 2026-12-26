/* You are working with a retail company and have been tasked with analyzing their sales data for the past year. They have provided you with a CSV file that contains the following fields: transaction_id (int) customer_id (int) product_id (int) sale_date (date) sale_amount (decimal) Using MySQL's DATE data type, you are required to answer the following questions:
What was the total sales amount for each month of the year?
What was the average sale amount for each month of the year?
What was the total sales amount for each quarter of the year?
What was the average sale amount for each quarter of the year? */

--Create a new MySQL database table
CREATE TABLE sales (
  transaction_id INT,
  customer_id INT,
  product_id INT,
  sale_date DATE,
  sale_amount DECIMAL(10,2)
);

-- Import the CSV file 
LOAD DATA INFILE 'path/to/file.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

--to calculate the total sales amount for each month of the year:
SELECT DATE_FORMAT(sale_date, '%Y-%m') AS month, SUM(sale_amount) AS total_sales
FROM sales
GROUP BY month
ORDER BY month;

--to calculate the average sale amount for each month of the year:
SELECT DATE_FORMAT(sale_date, '%Y-%m') AS month, AVG(sale_amount) AS avg_sale_amount
FROM sales
GROUP BY month
ORDER BY month;

--to calculate the total sales amount for each quarter of the year:
SELECT CONCAT(YEAR(sale_date), 'Q', QUARTER(sale_date)) AS quarter, SUM(sale_amount) AS total_sales
FROM sales
GROUP BY quarter
ORDER BY quarter;

-- to calculate the average sale amount for each quarter of the year:
SELECT CONCAT(YEAR(sale_date), 'Q', QUARTER(sale_date)) AS quarter, AVG(sale_amount) AS avg_sale_amount
FROM sales
GROUP BY quarter
ORDER BY quarter;
