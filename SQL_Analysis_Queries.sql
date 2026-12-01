SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity_Sold,
    AVG(Profit) AS Average_Profit
FROM dbo.Superstore;

SELECT 
    Category, 
    SUM(SALES) AS TOT_SALES, 
    SUM(PROFIT) AS TOT_PROFIT
FROM Superstore 
GROUP BY Category 
ORDER BY TOT_SALES DESC 

SELECT 
    Region, 
    SUM(SALES) AS TOT_SALES, 
    SUM(PROFIT) AS TOT_PROFIT
FROM Superstore
GROUP BY Region 
Order By TOT_SALES DESC 

SELECT 
    Sub_Category, 
    SUM(SALES) AS TOT_SALES, 
    SUM(PROFIT) AS TOT_PROFIT
FROM Superstore 
GROUP BY Sub_Category
HAVING SUM(PROFIT) < 0 
ORDER BY TOT_PROFIT DESC 

SELECT 
    Discount,
    COUNT(*) AS TOT_ORDERS, 
    SUM(SALES) AS TOT_SALES, 
    SUM(PROFIT) AS TOT_PROFIT,
    AVG(PROFIT) AS AVG_PROFIT
FROM Superstore
GROUP BY Discount
ORDER BY Discount 
