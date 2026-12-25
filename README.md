Pizza Analysis Using SQL and Power BI
1.	Project Overview
The project aims to analyse pizza sales to evaluate business performance, identify customer purchasing patterns and uncover sale trends that support data-driven decision-making. I use SQL data for data inspection, validation, exploration, and analysis. Power BI is used to develop an interactive dashboard that communicates key findings and business insights. 
2.	Project Objectives
The main objectives of the project include:
	Evaluate overall business performance using total revenue, average order value, total pizzas sold, total orders, average pizzas per order
	Identify daily, monthly, and hourly order trends to understand customer purchasing patterns
	Analyse the contribution of different pizza category and sizes to overall sales
	Identify the best selling and least selling pizza products based on revenue, quantity sold, and total orders.
	Develop and interactive Power BI dashboard to visualize key business metrics and sales trends
	Provide actionable and data-driven recommendations to improve sales performance and operational efficiency.
3.	Tools and Technologies
The tools used for this project are as shown in the table below:
Tool	Purpose
Excel	Data storage
SQL Server Management Studio	Data inspection and validation followed by writing and executing SQL queries
Power BI	Data visualization and interactive dashboard development

4.	Dataset Overview
The dataset contains historical pizza sales and transactions recorded throughout 2015. 
	Total records: 48,620
	Total columns: 12
	Reporting period: January to December 2015
	Pizza categories: Classic, Chicken, Supreme and Veggie
5.	Data Inspection and Validation
The dataset is inspected and validated using SQL to assess its structure, completeness, consistency, and accuracy. This process involves examining data types, identifying missing values and duplicate records, and verifying numerical calculations to ensure reliable analytical results. 
6.	SQL Queries
1.	Previewing the Dataset
SELECT TOP 10 *
FROM pizza_sales

 
2.	Total Number of Records
SELECT COUNT (*) AS total_records
FROM pizza_sales;
 
3.	Checking for Duplicate Pizza IDs
SELECT pizza_id, COUNT (*) AS occurences
FROM pizza_sales
GROUP BY pizza_id
HAVING COUNT (*) >1;
 
4.	Checking for Missing Values
SELECT *
FROM pizza_sales
WHERE pizza_id IS NULL
	OR order_id IS NULL
	OR quantity IS NULL
	OR total_price IS NULL
	OR order_date IS NULL
	OR order_time IS NULL
	OR pizza_category IS NULL;
 
5.	Check Column Data Types
SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'pizza_sales';
 
6.	Total Revenue
SELECT SUM(total_price) AS total_revenue
FROM pizza_sales;
 

7.	Average Order Value
SELECT ROUND(
	SUM(total_price)/ COUNT(DISTINCT order_id), 2
	) AS average_order_value
FROM pizza_sales;
 
8.	Total Pizzas Sold
SELECT SUM(quantity) AS total_pizzas_sold
FROM pizza_sales;
 
9.	Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales;
 
10.	Average Pizza per Order
SELECT ROUND(
	SUM(quantity) * 1.0 / COUNT(DISTINCT order_id), 2
	) AS average_pizzas_per_order
FROM pizza_sales;
 
Data Visualisation Using Power BI
Following data inspection, validation and exploratory analysis in SQL server, the dataset was connected in Power BI to develop an interactive two-page dashboard. DAX measures were created to calculate key performance indicators while calculated columns were developed to support chronological analysis. The first dashboard, as shown in Figure 1, provides a comprehensive overview of business performance from January to December 2015. It highlights total revenue, average order value, total pizzas sold, total orders and average pizzas per order. The dashboard incorporates interactive slicers to filter the dashboard by pizza category, pizza size and order date range. 
 
Figure 1: Pizza Sales Performance Overview Dashboard
The second dashboard evaluates individual pizza products based on revenue, quantity sold and total orders. The dashboard defines the highest performing products across product popularity, revenue generation and promotional activities as shown in Figure 2 below. 
 
Figure 2: Pizza Product Performance Analysis
Key Findings
Overall Sales Performance
Key performance indicator	Result
Total Revenue	$817,860.05
Average order value	$38.31
Total Orders	21,350
Total Pizzas Sold	49,574
Average Pizzas per Order	2.32
Order Trends
	Friday recorded the highest number of orders at 3,538, while Sunday recorded the lowest at 2,624.
	July was the busiest month, recording 1,935 orders, while October was the least busy month, with 1,646 orders.
	12:00 PM was the busiest ordering hour, recording 2,520 orders.
	A second period of high demand occurred between 5:00 PM and 6:00 PM, indicating increased demand during lunch and dinner periods.
Pizza Category Performance
The Classic pizza category contributed the largest proportion of total revenue at 26.91%, followed by Supreme at 25.46%, Chicken at 23.96%, and Veggie at 23.68%. The relatively balanced distribution indicates that all four categories contributed substantially to overall sales.
Individual Pizza Performance
Performance metric	Best-performing pizza	Result
Revenue	The Thai Chicken Pizza	$43,434.25
Quantity sold	The Classic Deluxe Pizza	2,453
Total orders	The Classic Deluxe Pizza	2,329
The Brie Carre Pizza was the lowest-performing product across all three metrics, generating $11,588.50 in revenue, selling 490 pizzas, and appearing in 480 orders.

Business Recommendations
Based on the analysis. The key recommendations for the business should be to:
	Optimize staffing during peak periods: Increasing staff availability on Fridays and during peak lunch and dinner hours can help accommodate higher customer demand.
	Promote underperforming sales periods: Introduce targeted discounts, meal bundles, and promotional offers during Sundays and historically quieter months.
	Prioritize high-performing products: Ensure sufficient ingredient availability for popular products such as the Thai Chicken Pizza and Classic Deluxe Pizza.
	Review low-performing products: Investigate pricing, customer preferences, ingredient costs, and marketing strategies for products such as the Brie Carre Pizza before considering menu adjustments.
	Increase average order value: Introduce complementary products, family meal bundles, and upselling strategies to improve the current average order value of $38.31.
	Maintain product variety: Continue offering all four pizza categories because each contributes a substantial share of overall revenue.

