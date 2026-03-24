use combinedsales;
-- KPI cards (Totals)
-- Q1. Total sales
select round(sum(SalesAmount),2) AS TotalSales
from salessheet_csv;

-- Q2. Total Profit
select round(sum(SalesAmount-TotalProductCost),2) AS TotalProfit
from salessheet_csv;

-- Q3. Total Orders
select count(SalesOrderNumber) AS TotalOrders
from salessheet_csv;

-- Q4. Total Production Cost
select sum(TotalProductCost) As TotalProductionCost
from salessheet_csv;

-- TIME SERIES (Year/Quarter/Month/Day)
-- Q5. Year-wise Sales
SELECT 
    d.`Calendar Year` AS CalendarYear,
    SUM(c.SalesAmount) AS TotalSales
FROM combinedsales c
JOIN dim_date d ON c.OrderDateKey = d.`Date Key`
GROUP BY d.`Calendar Year`
ORDER BY d.`Calendar Year`;

-- Q6.Month-wise Sales
SELECT 
    d.`Calendar Year` AS Year,
    d.`Month Number Of Year` AS MonthNumber,
    SUM(c.SalesAmount) AS TotalSales
FROM combinedsales c
JOIN dim_date d ON c.OrderDateKey = d.`Date Key`
GROUP BY d.`Calendar Year`, d.`Month Number Of Year`
ORDER BY d.`Calendar Year`, d.`Month Number Of Year`;

-- Q7. Quarter-wise Sales
SELECT 
    d.`Calendar Year` AS Year,
    d.`Calendar Quarter` AS Quarter,
    SUM(c.SalesAmount) AS TotalSales
FROM combinedsales c
JOIN dim_date d ON c.OrderDateKey = d.`Date Key`
GROUP BY d.`Calendar Year`, d.`Calendar Quarter`
ORDER BY d.`Calendar Year`, d.`Calendar Quarter`;

-- Q8. Day-wise Sales
SELECT 
    d.`Calendar Year` AS Year,
    d.`Month Number Of Year` AS MonthNumber,
    d.`Day Number Of Month` AS DayNumber,
    SUM(c.SalesAmount) AS TotalSales
FROM combinedsales c
JOIN dim_date d ON c.OrderDateKey = d.`Date Key`
GROUP BY d.`Calendar Year`, d.`Month Number Of Year`, d.`Day Number Of Month`
ORDER BY d.`Calendar Year`, d.`Month Number Of Year`, d.`Day Number Of Month`;

-- Q9. Sales by Month Name
SELECT 
    d.`Calendar Year` AS Year,
    d.`English Month Name` AS MonthName,
    SUM(c.SalesAmount) AS TotalSales
FROM combinedsales c
JOIN dim_date d ON c.OrderDateKey = d.`Date Key`
GROUP BY d.`Calendar Year`, d.`English Month Name`
ORDER BY d.`Calendar Year`,
   FIELD(d.`English Month Name`,'January','February','March','April','May','June','July','August','September','October','November','December');




