
USE superstore_db;
-- Checking row count
select count(*) from super_store1;

-- Date range
SELECT 
    MIN(`Order Date`) AS first_order,
    MAX(`Order Date`) AS last_order
FROM super_store1;

-- Total sales and profit
SELECT
	   ROUND(SUM(Sales),2) AS total_sales,
	   ROUND(SUM(Profit),2) as total_profit
from super_store1;

-- Sales and Profit by Category + the Profit margins
SELECT Category,
	   ROUND(SUM(Sales),2) AS total_sales,
	   ROUND(SUM(Profit),2) as total_profit,
       ROUND(SUM(Profit)/SUM(Sales)*100,2) AS profit_margin_percent
FROM super_store1
GROUP BY Category
ORDER BY total_sales DESC;

-- Sub-Category breakdown
SELECT `Sub-Category`,
	   ROUND(SUM(Sales),2) AS total_sales,
	   ROUND(SUM(Profit),2) as total_profit
FROM super_store1
WHERE Category='Furniture'
GROUP BY `Sub-Category`
ORDER BY total_sales DESC;

-- Discount analysis
SELECT 
    `Sub-Category`,
    ROUND(AVG(Discount)*100,2) AS avg_discount_percent
FROM super_store1
WHERE Category = 'Furniture'
GROUP BY `Sub-Category`
ORDER BY avg_discount_percent DESC;

-- Discount vs Profit
SELECT 
    Discount,
    ROUND(SUM(Profit),2) AS total_profit,
    COUNT(*) AS order_count
FROM super_store1
WHERE `Sub-Category` = 'Tables'
GROUP BY Discount
ORDER BY Discount;
-- Tables are profitable at full price.
-- Losses are driven primarily by aggressive discounting (30–50%).
-- Recommendation:
-- Implement discount cap ~20% for Tables unless strategic clearance event.


-- Tables profit by region
SELECT 
    Region,
    ROUND(SUM(Sales),2) AS total_sales,
    ROUND(SUM(Profit),2) AS total_profit
FROM super_store1
WHERE `Sub-Category` = 'Tables'
GROUP BY Region
ORDER BY total_profit ASC;

-- Tables discount by region
SELECT 
    Region,
    ROUND(AVG(Discount)*100,2) AS avg_discount_percent
FROM super_store1
WHERE `Sub-Category` = 'Tables'
GROUP BY Region
ORDER BY avg_discount_percent DESC;

