--QUERY 1
SELECT
    SUM(Quantity * UnitPrice) AS Total_Revenue
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND InvoiceNo NOT LIKE 'C%';

--QUERY 2


-- QUERY 3: Top 10 Countries by Revenue

SELECT
    Country,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND InvoiceNo NOT LIKE 'C%'
GROUP BY Country
ORDER BY Total_Revenue DESC
LIMIT 10;

-- QUERY 4: Monthly Revenue Analysis

SELECT
    SUBSTR(InvoiceDate, 7, 4) || '-' ||
    SUBSTR(InvoiceDate, 4, 2) AS Month,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Monthly_Revenue
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND InvoiceNo NOT LIKE 'C%'
GROUP BY Month
ORDER BY Month;

-- QUERY 5: Top 10 Best-Selling Products

SELECT
    StockCode,
    Description,
    SUM(Quantity) AS Total_Quantity_Sold
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND InvoiceNo NOT LIKE 'C%'
GROUP BY StockCode, Description
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;

-- QUERY 6: Top 10 Customers by Revenue

SELECT
    CustomerID,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND CustomerID IS NOT NULL
AND InvoiceNo NOT LIKE 'C%'
GROUP BY CustomerID
ORDER BY Total_Revenue DESC
LIMIT 10;

-- QUERY 7: Average Order Value

SELECT
    ROUND(
        SUM(Quantity * UnitPrice) /
        COUNT(DISTINCT InvoiceNo), 2
    ) AS Average_Order_Value
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND InvoiceNo NOT LIKE 'C%';

-- QUERY 8: Country-wise Sales Analysis

SELECT
    Country,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND InvoiceNo NOT LIKE 'C%'
GROUP BY Country
ORDER BY Total_Revenue DESC;

-- QUERY 9: Repeat Customer Analysis

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND CustomerID IS NOT NULL
AND InvoiceNo NOT LIKE 'C%'
GROUP BY CustomerID
HAVING COUNT(DISTINCT InvoiceNo) > 1
ORDER BY Total_Orders DESC;

-- QUERY 10: Highest Revenue Month

SELECT
    SUBSTR(InvoiceDate, 7, 4) || '-' ||
    SUBSTR(InvoiceDate, 4, 2) AS Month,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND InvoiceNo NOT LIKE 'C%'
GROUP BY Month
ORDER BY Total_Revenue DESC
LIMIT 1;

-- QUERY 11: Quantity vs Revenue Analysis

SELECT
    StockCode,
    Description,
    SUM(Quantity) AS Total_Quantity,
    ROUND(SUM(Quantity * UnitPrice), 2) AS Total_Revenue
FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND InvoiceNo NOT LIKE 'C%'
GROUP BY StockCode, Description
ORDER BY Total_Quantity DESC
LIMIT 20;

-- QUERY 12: Final Business Insights

SELECT
    ROUND(SUM(Quantity * UnitPrice), 2)
        AS Total_Revenue,

    COUNT(DISTINCT InvoiceNo)
        AS Total_Orders,

    COUNT(DISTINCT CustomerID)
        AS Total_Customers,

    SUM(Quantity)
        AS Total_Quantity_Sold,

    ROUND(
        SUM(Quantity * UnitPrice) /
        COUNT(DISTINCT InvoiceNo), 2
    ) AS Average_Order_Value

FROM online_retail
WHERE Quantity > 0
AND UnitPrice > 0
AND InvoiceNo NOT LIKE 'C%';