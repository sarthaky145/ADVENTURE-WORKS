USE adventure_works;


-- 1.TOTAL SALES AMOUNT -----------
SELECT
    ROUND(SUM(SalesAmount) / 1000000, 2) AS Total_Sales
FROM fact_sales;

-- 2. PRODUCTION COUNT -----------
SELECT
    ROUND(SUM(TotalProductCost) / 1000000, 2) AS Production_Cost
FROM fact_sales;

-- 3.PROFIT -----------------
SELECT
    ROUND(
        (SUM(SalesAmount) - SUM(TotalProductCost)) / 1000000,
        2
    ) AS Profit
FROM fact_sales;

-- 4. PROFIT MARGIN-------------------
SELECT
    ROUND(
        (SUM(SalesAmount) - SUM(TotalProductCost))
        / NULLIF(SUM(SalesAmount), 0) * 100,
        2
    ) AS Profit_Margin_Percentage
FROM fact_sales;

-- 5. CUSTOMER COUNT--------------------
SELECT
    COUNT(DISTINCT CustomerKey) AS Total_Customers
FROM fact_sales;

-- 6. ORDER QUANTITY---------------
SELECT
    COUNT(DISTINCT CONCAT(
        SalesOrderNumber, '-', SalesOrderLineNumber
    )) AS Order_Quantity
FROM fact_sales;


-- 7. MONTHLY SALES---------------
SELECT
    YEAR(Order_Date) AS Sales_Year,
    MONTHNAME(Order_Date) AS Sales_Month,
    ROUND(SUM(SalesAmount) / 1000000, 2) AS Total_SaleS
FROM vw_sales_star
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    MONTHNAME(Order_Date);
    
-- 8. QUARTER-WISE SALES -----------
SELECT
    YEAR(Order_Date) AS Sales_Year,
    QUARTER(Order_Date) AS Sales_Quarter,
    ROUND(SUM(SalesAmount) / 1000000, 2) AS Total_Sales
FROM vw_sales_star
GROUP BY
    YEAR(Order_Date),
    QUARTER(Order_Date)
ORDER BY
    YEAR(Order_Date),
    QUARTER(Order_Date);
    
    
-- 9.YEAR-WISE SALES-----------------
SELECT
    YEAR(Order_Date) AS Sales_Year,
    ROUND(SUM(SalesAmount) / 1000000, 2) AS Total_Sales
FROM vw_sales_star
GROUP BY
    YEAR(Order_Date)
ORDER BY
    YEAR(Order_Date);
    
-- 10.SALES AMOUNT VS PRODUCTION COST------------
SELECT
    YEAR(Order_Date) AS Sales_Year,
    MONTH(Order_Date) AS Month_Number,
    MONTHNAME(Order_Date) AS Sales_Month,
    ROUND(SUM(SalesAmount) / 1000000, 2) AS Sales_Amount,
    ROUND(SUM(TotalProductCost) / 1000000, 2) AS Production_Cost
FROM vw_sales_star
GROUP BY
    YEAR(Order_Date),
    MONTH(Order_Date),
    MONTHNAME(Order_Date)
ORDER BY
    YEAR(Order_Date),
    MONTH(Order_Date);
    
-- 11. PROFIT OVER COUNTRY----------
    SELECT
    SalesTerritoryCountry AS Country,
    ROUND(
        SUM(SalesAmount - TotalProductCost) / 1000000,
        2
    ) AS Profit_Millions
FROM vw_sales_star
GROUP BY SalesTerritoryCountry
ORDER BY Profit_Millions DESC;
    
-- 12. SALES BY TERRITORY REGION-------
SELECT
    SalesTerritoryRegion AS Territory_Region,
    ROUND(SUM(SalesAmount) / 1000000, 2) AS Total_Sales
FROM vw_sales_star
GROUP BY
    SalesTerritoryRegion
ORDER BY
    Total_Sales DESC;
    
-- 13. YEAR-WISE SALES FILTER ----------
    SELECT
    YEAR(Order_Date) AS Sales_Year,
    ROUND(SUM(SalesAmount) / 1000000, 2) AS Total_Sales
FROM vw_sales_star
WHERE YEAR(Order_Date) = 2014
GROUP BY YEAR(Order_Date);
    
-- 14. SALES BY TERRITORY REGION FOR A SELECTED YEAR-------------
SELECT
YEAR(Order_Date) AS Sales_Year,
SalesTerritoryRegion AS Territory_Region,
ROUND(SUM(SalesAmount) / 1000000, 2) AS Total_Sales_Millions
FROM vw_sales_star
WHERE YEAR(Order_Date) = 2014
GROUP BY
YEAR(Order_Date),
SalesTerritoryRegion
ORDER BY
Total_Sales_Millions DESC;
    
    
-- 15. TOTAL UNITS SOLD--------
SELECT
    SUM(OrderQuantity) AS Total_Units_Sold
FROM fact_sales;

-- 16. AVERAGE ORDER VALUE ----------------
SELECT
    ROUND(
        SUM(SalesAmount) / COUNT(DISTINCT SalesOrderNumber),
        2
    ) AS Average_Order_Value
FROM fact_sales;


-- 17.TOTAL TAX COLLECTED
SELECT
    ROUND(SUM(TaxAmt) / 1000000, 2) AS Total_Tax
FROM fact_sales;

-- 18. AVERAGE SELLING PRICE ------------
SELECT
    ROUND(AVG(UnitPrice), 2) AS Average_Selling_Price
FROM fact_sales;

