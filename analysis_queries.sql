-- =====================================================
-- Retail Analytics Insight System  
-- Queries
-- Mohammed Hasan
-- =====================================================

-- 1. Monthly Total Retail Sales
SELECT d.Year, d.Month,
       SUM(s.Retail_Sales) AS Total_Retail_Sales
FROM sales_info s
JOIN date_dim d ON s.Date_ID = d.Date_ID
GROUP BY d.Year, d.Month
ORDER BY d.Year, d.Month;

-- 2. Yearly Retail Sales Trend 
SELECT d.Year,
       SUM(s.Retail_Sales) AS Total_Retail_Sales
FROM sales_info s
JOIN date_dim d ON s.Date_ID = d.Date_ID
GROUP BY d.Year
ORDER BY d.Year;

-- 3. Top 3 Best Selling Items 
SELECT i.Item_Description,
       SUM(s.Retail_Sales) AS Total_Sales
FROM sales_info s
JOIN items i ON s.Item_Code = i.Item_Code
GROUP BY i.Item_Description
ORDER BY Total_Sales DESC
LIMIT 3;

-- 4. Sales by Item Type
SELECT i.Item_Type,
       SUM(s.Retail_Sales) AS Total_Retail_Sales
FROM sales_info s
JOIN items i ON s.Item_Code = i.Item_Code
GROUP BY i.Item_Type
ORDER BY Total_Retail_Sales DESC;

-- 5. Top 3 Supplier Performance 
SELECT sup.Supplier_Name,
       SUM(s.Retail_Sales) AS Total_Retail_Sales
FROM sales_info s
JOIN suppliers sup ON s.Supplier_ID = sup.Supplier_ID
GROUP BY sup.Supplier_Name
ORDER BY Total_Retail_Sales DESC
LIMIT 3;

-- 6. Retail vs Warehouse
SELECT d.Year,
       SUM(s.Retail_Sales) AS Retail_Total,
       SUM(s.Warehouse_Sales) AS Warehouse_Total
FROM sales_info s
JOIN date_dim d ON s.Date_ID = d.Date_ID
GROUP BY d.Year
ORDER BY d.Year;

-- 7. Highest Performing Month per Year
SELECT d.Year, d.Month,
       SUM(s.Retail_Sales) AS Total_Sales
FROM sales_info s
JOIN date_dim d ON s.Date_ID = d.Date_ID
GROUP BY d.Year, d.Month
ORDER BY Total_Sales DESC
LIMIT 3;

-- 8. Monthly Analysis   
SELECT d.Month,
       AVG(s.Retail_Sales) AS Avg_Monthly_Sales
FROM sales_info s
JOIN date_dim d ON s.Date_ID = d.Date_ID
GROUP BY d.Month
ORDER BY d.Month;

-- 9. Total Sales per Supplier 
SELECT i.Item_Type, sup.Supplier_Name,
       SUM(s.Retail_Sales) AS Total_Sales
FROM sales_info s
JOIN items i ON s.Item_Code = i.Item_Code
JOIN suppliers sup ON s.Supplier_ID = sup.Supplier_ID
GROUP BY i.Item_Type, sup.Supplier_Name
ORDER BY i.Item_Type, Total_Sales DESC;








