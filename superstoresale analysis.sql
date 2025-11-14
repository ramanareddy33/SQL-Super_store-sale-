-- 1. Total Sales & Profit by Region and Category
-- Note: If Profit column does not exist, replace Profit with Sales

-- Total Sales by Region
SELECT 
    Region,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Total Sales by Category
SELECT 
    Category,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Total Sales by Region + Category
SELECT
    Region,
    Category,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY Region, Category
ORDER BY Region, Total_Sales DESC;


-- 2. Top 5 Most Profitable Products
-- Replace Profit with actual profit column if available
SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 5;


-- 3. Month-over-Month Sales Growth
WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
        SUM(Sales) AS Total_Sales
    FROM superstore_final_dataset
    GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
),
calc AS (
    SELECT
        Month,
        Total_Sales,
        LAG(Total_Sales) OVER (ORDER BY Month) AS Previous_Month_Sales
    FROM monthly_sales
)
SELECT
    Month,
    Total_Sales,
    Previous_Month_Sales,
    (Total_Sales - Previous_Month_Sales) AS MoM_Change,
    ROUND(
        (Total_Sales - Previous_Month_Sales) / Previous_Month_Sales * 100,
        2
    ) AS MoM_Percentage
FROM calc;


-- 4. Products with Declining Sales Trends
WITH monthly_product_sales AS (
    SELECT
        Product_Name,
        DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
        SUM(Sales) AS Total_Sales
    FROM superstore_final_dataset
    GROUP BY Product_Name, DATE_FORMAT(Order_Date, '%Y-%m')
),
trend AS (
    SELECT
        Product_Name,
        Month,
        Total_Sales,
        LAG(Total_Sales) OVER (
            PARTITION BY Product_Name ORDER BY Month
        ) AS Prev_Sales
    FROM monthly_product_sales
)
SELECT
    Product_Name,
    Month,
    Total_Sales,
    Prev_Sales,
    (Total_Sales - Prev_Sales) AS Sales_Change
FROM trend
WHERE Prev_Sales IS NOT NULL
  AND Total_Sales < Prev_Sales
ORDER BY Product_Name, Month;

-- 5. Regional Sales Breakdown
SELECT
    Region,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY Region
ORDER BY Total_Sales DESC;


-- 6. Category & Subcategory Sales Performance
SELECT
    Category,
    Sub_Category,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY Category, Sub_Category
ORDER BY Total_Sales DESC;


-- 7. Customer Purchase Behavior (Total Orders & Spend)
SELECT
    Customer_Name,
    COUNT(Order_ID) AS Total_Orders,
    SUM(Sales) AS Total_Spend
FROM superstore_final_dataset
GROUP BY Customer_Name
ORDER BY Total_Spend DESC;


-- 8. Shipping Mode Sales Contribution
SELECT
    Ship_Mode,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY Ship_Mode
ORDER BY Total_Sales DESC;


-- 9. Top 10 Highest Revenue Products
SELECT
    Product_Name,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY Product_Name
ORDER BY Total_Sales DESC
LIMIT 10;


-- 10. State-Level Sales Performance
SELECT
    State,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY State
ORDER BY Total_Sales DESC;


-- 11. City-Level Sales Performance (Top 10 Cities)
SELECT
    City,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY City
ORDER BY Total_Sales DESC
LIMIT 10;


-- 12. Yearly Sales Trend
SELECT
    YEAR(Order_Date) AS Year,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY YEAR(Order_Date)
ORDER BY Year;


-- 13. Category-Wise Yearly Sales Trend
SELECT
    Category,
    YEAR(Order_Date) AS Year,
    SUM(Sales) AS Total_Sales
FROM superstore_final_dataset
GROUP BY Category, YEAR(Order_Date)
ORDER BY Category, Year;


-- 14. Best Customers by Region
SELECT
    Region,
    Customer_Name,
    SUM(Sales) AS Total_Spend
FROM superstore_final_dataset
GROUP BY Region, Customer_Name
ORDER BY Region, Total_Spend DESC;


-- 15. Average Order Value (AOV) Per Customer
SELECT
    Customer_Name,
    SUM(Sales) / COUNT(Order_ID) AS Average_Order_Value
FROM superstore_final_dataset
GROUP BY Customer_Name
ORDER BY Average_Order_Value DESC;


-- 16. Repeat Purchase Customers
SELECT
    Customer_ID,
    Customer_Name,
    COUNT(DISTINCT Order_ID) AS Num_Orders
FROM superstore_final_dataset
GROUP BY Customer_ID, Customer_Name
HAVING Num_Orders > 1
ORDER BY Num_Orders DESC;


-- 17. RFM Preparation (Recency, Frequency, Monetary)
-- Recency = Days since last order
-- Frequency = Total number of orders
-- Monetary = Total spend
SELECT
    Customer_ID,
    Customer_Name,
    DATEDIFF(CURDATE(), MAX(Order_Date)) AS Recency,
    COUNT(DISTINCT Order_ID) AS Frequency,
    SUM(Sales) AS Monetary
FROM superstore_final_dataset
GROUP BY Customer_ID, Customer_Name
ORDER BY Monetary DESC;


-- 18. Category Contribution Percentage
SELECT
    Category,
    ROUND(SUM(Sales) / (SELECT SUM(Sales) FROM superstore_final_dataset) * 100, 2)
        AS Contribution_Percentage
FROM superstore_final_dataset
GROUP BY Category
ORDER BY Contribution_Percentage DESC;


-- 19. Top Selling Sub-Category Per Region
SELECT
    Region,
    Sub_Category,
    SUM(Sales) AS Total_Sales,
    RANK() OVER (PARTITION BY Region ORDER BY SUM(Sales) DESC) AS Rank_In_Region
FROM superstore_final_dataset
GROUP BY Region, Sub_Category
HAVING Rank_In_Region = 1;


-- 20. Monthly Category Performance
WITH monthly_category AS (
    SELECT
        DATE_FORMAT(Order_Date, '%Y-%m') AS Month,
        Category,
        SUM(Sales) AS Total_Sales
    FROM superstore_final_dataset
    GROUP BY DATE_FORMAT(Order_Date, '%Y-%m'), Category
)
SELECT *
FROM monthly_category
ORDER BY Month, Category;






