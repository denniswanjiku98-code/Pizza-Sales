USE [Pizza Sales];

### First 10 Records
SELECT TOP 10 *
FROM pizza_sales;

## Total Number of Records
SELECT COUNT (*) AS total_records
FROM pizza_sales;

## Checking for Duplicate Pizza IDs
SELECT pizza_id, COUNT (*) AS occurences
FROM pizza_sales
GROUP BY pizza_id
HAVING COUNT (*) >1;

## Check for Missing Values
SELECT *
FROM pizza_sales
WHERE pizza_id IS NULL
	OR order_id IS NULL
	OR quantity IS NULL
	OR total_price IS NULL
	OR order_date IS NULL
	OR order_time IS NULL
	OR pizza_category IS NULL;

## Column Data Types
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'pizza_sales';

## Total Revenue
SELECT SUM(total_price) AS total_revenue
FROM pizza_sales;

## Average Order Value
SELECT ROUND(
	SUM(total_price)/ COUNT(DISTINCT order_id), 2
	) AS average_order_value
FROM pizza_sales;

## Total Pizzas Sold
SELECT SUM(quantity) AS total_pizzas_sold
FROM pizza_sales;

## Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;

## Average Pizza Per Order
SELECT ROUND(
	SUM(quantity) * 1.0 / COUNT(DISTINCT order_id), 2
	) AS average_pizzas_per_order
FROM pizza_sales;