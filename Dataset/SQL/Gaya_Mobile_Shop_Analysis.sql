SELECT COUNT(*) 
FROM sales_data;
SELECT *
FROM sales_data
LIMIT 10;
SELECT SUM(Revenue_INR) AS Total_Revenue
FROM sales_data;
SELECT
    Clean_Category,
    SUM(Revenue_INR) AS Total_Revenue
FROM sales_data
GROUP BY Clean_Category
ORDER BY Total_Revenue DESC;
SELECT
    Clean_Payment_Mode,
    COUNT(*) AS Total_Transactions,
    SUM(Revenue_INR) AS Total_Revenue
FROM sales_data
GROUP BY Clean_Payment_Mode
ORDER BY Total_Revenue DESC;
SELECT
    Clean_Customer_Type,
    COUNT(*) AS Total_Transactions,
    SUM(Revenue_INR) AS Total_Revenue
FROM sales_data
GROUP BY Clean_Customer_Type
ORDER BY Total_Revenue DESC;
SELECT
    Clean_Product,
    SUM(Quantity) AS Total_Units_Sold,
    SUM(Revenue_INR) AS Total_Revenue
FROM sales_data
GROUP BY Clean_Product
ORDER BY Total_Revenue DESC;
PRAGMA table_info(sales_data);
SELECT
    substr(Date, 1, 7) AS Month,
    SUM(Revenue_INR) AS Total_Revenue
FROM sales_data
WHERE Date IS NOT NULL
GROUP BY Month
ORDER BY Month;
SELECT
    substr(Clean_Data, 1, 7) AS Month,
    SUM(Revenue_INR) AS Total_Revenue
FROM sales_data
WHERE Clean_Data IS NOT NULL
GROUP BY Month
ORDER BY Month;
SELECT
    '2026-' || printf('%02d', CAST(substr(Clean_Data, 1, instr(Clean_Data, '/') - 1) AS INTEGER)) AS Month,
    SUM(Revenue_INR) AS Total_Revenue
FROM sales_data
WHERE Clean_Data IS NOT NULL
GROUP BY Month
ORDER BY Month;
SELECT
    Clean_Product,
    SUM(Revenue_INR) AS Total_Revenue
FROM sales_data
GROUP BY Clean_Product
ORDER BY Total_Revenue DESC
LIMIT 5;
SELECT
    ROUND(AVG(Revenue_INR), 2) AS Average_Revenue
FROM sales_data;
SELECT
    COUNT(*) AS Total_Transactions
FROM sales_data;
SELECT
    Sale_ID,
    Clean_Product,
    Quantity,
    Revenue_INR
FROM sales_data
ORDER BY Revenue_INR DESC
LIMIT 1;
SELECT
    MIN(Revenue_INR) AS Minimum_Revenue,
    MAX(Revenue_INR) AS Maximum_Revenue
FROM sales_data;
SELECT
    Clean_Data AS Sale_Date,
    COUNT(*) AS Total_Transactions,
    SUM(Revenue_INR) AS Daily_Revenue
FROM sales_data
WHERE Clean_Data IS NOT NULL
GROUP BY Clean_Data
ORDER BY Daily_Revenue DESC
LIMIT 10;


