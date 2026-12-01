CREATE DATABASE IF NOT EXISTS awesome_chocolates;
USE awesome_chocolates;
SHOW DATABASES;
CREATE TABLE chocolate_sales (
    sales_person VARCHAR(100),
    country VARCHAR(50),
    product VARCHAR(100),
    date DATE,
    amount DECIMAL(15, 2),
    boxes_shipped INT,
    year INT,
    month VARCHAR(20),
    month_number INT,
    quarter INT,
    day VARCHAR(20),
    revenue_per_box DECIMAL(15, 2)
);
SHOW TABLES;
DESCRIBE chocolate_sales;
SELECT *
FROM chocolate_sales
LIMIT 5;

SELECT COUNT(*) AS total_records
FROM chocolate_sales;

SELECT *
FROM chocolate_sales;

SELECT DISTINCT country
FROM chocolate_sales;

SELECT DISTINCT product
FROM chocolate_sales;

SELECT COUNT(*) AS total_transactions
FROM chocolate_sales;

SELECT SUM(amount) AS total_revenue
FROM chocolate_sales;

SELECT SUM(boxes_shipped) AS total_boxes
FROM chocolate_sales;

SELECT ROUND(AVG(amount), 2) AS average_sales
FROM chocolate_sales;

SELECT
    MAX(amount) AS highest_sale,
    MIN(amount) AS lowest_sale
FROM chocolate_sales;

SELECT *
FROM chocolate_sales
WHERE amount > 10000
ORDER BY amount DESC;

SELECT COUNT(*) AS total_records
FROM chocolate_sales;

SELECT
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_revenue,
    SUM(boxes_shipped) AS total_boxes,
    ROUND(AVG(amount), 2) AS average_sales,
    COUNT(DISTINCT country) AS total_countries,
    COUNT(DISTINCT product) AS total_products,
    COUNT(DISTINCT sales_person) AS total_salespeople
FROM chocolate_sales;

SELECT
    country,
    SUM(amount) AS total_revenue
FROM chocolate_sales
GROUP BY country
ORDER BY total_revenue DESC;

SELECT
    product,
    SUM(amount) AS total_revenue
FROM chocolate_sales
GROUP BY product
ORDER BY total_revenue DESC
LIMIT 5;


SELECT
    sales_person,
    SUM(amount) AS total_revenue
FROM chocolate_sales
GROUP BY sales_person
ORDER BY total_revenue DESC
LIMIT 5;


SELECT
    year,
    month_number,
    month,
    SUM(amount) AS monthly_revenue
FROM chocolate_sales
GROUP BY year, month_number, month
ORDER BY year, month_number;

SELECT
    year,
    quarter,
    SUM(amount) AS quarterly_revenue
FROM chocolate_sales
GROUP BY year, quarter
ORDER BY year, quarter;


SELECT
    product,
    SUM(amount) AS total_revenue
FROM chocolate_sales
GROUP BY product
ORDER BY total_revenue ASC
LIMIT 5;


SELECT
    country,
    COUNT(*) AS transactions,
    SUM(amount) AS total_revenue,
    SUM(boxes_shipped) AS total_boxes,
    ROUND(AVG(amount), 2) AS average_sales
FROM chocolate_sales
GROUP BY country
ORDER BY total_revenue DESC;


SELECT
    product,
    SUM(amount) AS total_revenue,
    SUM(boxes_shipped) AS total_boxes,
    ROUND(
        SUM(amount) / NULLIF(SUM(boxes_shipped), 0),
        2
    ) AS revenue_per_box
FROM chocolate_sales
GROUP BY product
ORDER BY revenue_per_box DESC;