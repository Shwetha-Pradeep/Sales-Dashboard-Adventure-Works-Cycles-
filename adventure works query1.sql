
ALTER TABLE dimcustomer
change `ï»¿Customer Key` CustomerKey int ;
ALTER TABLE dimcustomer
change `First Name` FirstName text ;
ALTER TABLE dimcustomer
change `Last Name` LastName text ;
describe dimcustomer;

-- PRODUCT-WISE SALES
SELECT 
    p.EnglishProductName AS ProductName,
    round(SUM(c.SalesAmount),2) AS TotalSales
FROM salessheet_csv c
JOIN dim_product1 p ON c.ProductKey = p.ProductKey
GROUP BY p.EnglishProductName
ORDER BY TotalSales DESC;

-- CATEGORY-WISE SALES
SELECT 
    p.ProductSubcategoryKey,
       round(SUM(c.SalesAmount),2) AS TotalSales
FROM salessheet_csv c
JOIN dim_product1 p ON c.ProductKey = p.ProductKey
GROUP BY p.ProductSubcategoryKey
ORDER BY TotalSales DESC;

-- CUSTOMER-WISE SALES
SELECT 
    c.CustomerKey,
    c.FirstName,
    c.LastName,
    round(sum(s.SalesAmount),2) AS TotalSales
FROM salessheet_csv s
JOIN dimcustomer c ON s.CustomerKey = c.CustomerKey
GROUP BY c.CustomerKey, c.FirstName, c.LastName
ORDER BY TotalSales DESC;


-- TOP 10 PRODUCTS BY SALES
SELECT 
    p.EnglishProductName AS Product,
   round(sum(c.SalesAmount),2) AS TotalSales
FROM salessheet_csv c
JOIN dim_product1 p ON c.ProductKey = p.ProductKey
GROUP BY p.EnglishProductName
ORDER BY TotalSales DESC
LIMIT 10;

-- TOP 10 CUSTOMERS BY SALES
SELECT 
    cu.CustomerKey,
    CONCAT(cu.FirstName, ' ', cu.LastName) AS CustomerName,
    SUM(c.SalesAmount) AS TotalSales
FROM combinedsales c
JOIN csv_dim_customer cu
    ON c.CustomerKey = cu.CustomerKey
GROUP BY cu.CustomerKey, CustomerName
ORDER BY TotalSales DESC
LIMIT 10;











