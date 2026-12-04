#Q0 UNION:
USE adventure_works;
CREATE TABLE fact_internet_sales_union AS
SELECT * FROM `copy of factinternetsales csv 1`
UNION ALL
SELECT * FROM `fact_internet_sales_new csv`;
select count(*) from fact_internet_sales_union;
#Q1 Production Name:
SELECT s.*, p.EnglishProductName AS ProductName
FROM fact_internet_sales_union s
LEFT JOIN `dimproduct csv` p
ON s.ProductKey = p.ProductKey;
#Q2 CustomerFullName&UnitPrice
SELECT s.*,
       CONCAT_WS(' ', c.FirstName, NULLIF(c.MiddleName, ''), c.LastName) AS CustomerFullName,
       p.`Unit price` AS UnitPrice
FROM fact_internet_sales_union s
LEFT JOIN `dimcustomer csv` c
ON s.CustomerKey = c.CustomerKey
LEFT JOIN `dimproduct csv` p
ON s.ProductKey = p.ProductKey;

#Q3 Date Caculations:
SELECT d.*,
    YEAR(d.calculatedOrderDate) AS Year,
    MONTH(d.calculatedOrderDate) AS MonthNo,
    MONTHNAME(d.calculatedOrderDate) AS MonthFullName,
    CONCAT('Q', QUARTER(d.calculatedOrderDate)) AS Quarter,
    DATE_FORMAT(d.calculatedOrderDate, '%Y-%b') AS YearMonth,
    DAYOFWEEK(d.calculatedOrderDate) AS WeekdayNo,
    DAYNAME(d.calculatedOrderDate) AS WeekdayName,
    MOD(MONTH(d.calculatedOrderDate) + 8, 12) + 1 AS FinancialMonth,
    CONCAT('Q', CEIL((MOD(MONTH(d.calculatedOrderDate) + 8, 12) + 1) / 3))
    AS FinancialQuarter
FROM (SELECT *,
           STR_TO_DATE(CAST(OrderDateKey AS CHAR), '%Y%m%d') AS calculatedOrderDate
    FROM fact_internet_sales_union) AS d;
#Q4 Sales Amount:
SELECT
    s.*,p.`Unit price` AS UnitPrice,
    (p.`Unit price` * s.OrderQuantity *(1 - s.UnitPriceDiscountPct)) AS CalculatedSalesAmount
FROM fact_internet_sales_union s
LEFT JOIN `dimproduct csv` p
ON s.ProductKey = p.ProductKey;
#Q5 Production Cost:
SELECT
    s.*,p.StandardCost AS UnitCost,
    CAST(p.StandardCost AS DECIMAL(18,2)) * s.OrderQuantity
    AS ProductionCost
FROM fact_internet_sales_union s
LEFT JOIN `dimproduct csv` p
ON s.ProductKey = p.ProductKey;

#Q6 Profit:
SELECT *,
       (CAST(`Unit price` AS DECIMAL(10,2)) - CAST(StandardCost AS DECIMAL(10,2)))
       * OrderQuantity * (1 - UnitPriceDiscountPct) AS Profit
FROM fact_internet_sales_union s
JOIN `dimproduct csv` p
ON s.ProductKey = p.ProductKey;

#Q7 Month-wise sales
SELECT
    YEAR(OrderDate) AS Year,
    MONTH(OrderDate) AS MonthNo,
    MONTHNAME(OrderDate) AS Month,
    SUM(SalesAmount) AS TotalSales
FROM sales_with_product
where OrderDate is not null and year(OrderDate) = 2004
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate),
    MONTHNAME(OrderDate)
ORDER BY Year, MonthNo;

#Q8 Year-wise Sales:
SELECT
    YEAR(STR_TO_DATE(CAST(s.OrderDateKey AS CHAR), '%Y%m%d')) AS Year,
    SUM(
        CAST(p.`Unit price` AS DECIMAL(10,2))
        * s.OrderQuantity
        * (1 - s.UnitPriceDiscountPct)
    ) AS TotalSales
FROM fact_internet_sales_union s
JOIN `dimproduct csv` p
ON s.ProductKey = p.ProductKey
WHERE s.OrderDateKey IS NOT NULL
GROUP BY Year
ORDER BY Year;

#Q9 Month-wise Sales:
SELECT
    MONTHNAME(STR_TO_DATE(CAST(OrderDateKey AS CHAR), '%Y%m%d')) AS Month,
    SUM(SalesAmount) AS TotalSales
FROM sales_with_product
GROUP BY MONTH(OrderDate), Month
ORDER BY MONTH(OrderDate);

#Q10 Quarter-wise Sales:
SELECT
    QUARTER(STR_TO_DATE(CAST(OrderDateKey AS CHAR), '%Y%m%d')) AS Quarter,
    SUM(SalesAmount) AS TotalSales
FROM sales_with_product
WHERE STR_TO_DATE(CAST(OrderDateKey AS CHAR), '%Y%m%d') IS NOT NULL
GROUP BY Quarter
ORDER BY Quarter;

#Q11 Sales vs Production Cost:
SELECT
    YEAR(STR_TO_DATE(CAST(s.OrderDateKey AS CHAR), '%Y%m%d')) AS Year,
    SUM(CAST(p.`Unit price` AS DECIMAL(10,2)) * s.OrderQuantity * (1 - s.UnitPriceDiscountPct)) AS SalesAmount,
    SUM(CAST(p.StandardCost AS DECIMAL(10,2)) * s.OrderQuantity) AS ProductionCost
FROM fact_internet_sales_union s
JOIN `dimproduct csv` p
ON s.ProductKey = p.ProductKey
GROUP BY Year
ORDER BY Year;

#Q12(a) Product-wise Performance:
SELECT
    ProductName,
    SUM(SalesAmount) AS TotalSales
FROM sales_with_product
GROUP BY ProductName
ORDER BY TotalSales DESC;

#Q12(b) Customer-wise Performance:
SELECT
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    SUM(s.SalesAmount) AS TotalSales
FROM sales_with_product s
JOIN `dimcustomer csv` c
ON s.CustomerKey = c.CustomerKey
GROUP BY CustomerName
ORDER BY TotalSales DESC;

#Q12(c) Region-wise sales:
SELECT
    r.SalesTerritoryRegion AS Region,
    SUM(s.SalesAmount) AS TotalSales
FROM sales_with_product s
JOIN `dimsalesterritory csv` r
ON s.SalesTerritoryKey = r.SalesTerritoryKey
GROUP BY Region;

#Q13
CREATE TABLE dashboard_kpi AS
SELECT
    SUM(CAST(p.`Unit price` AS DECIMAL(10,2))
        * s.OrderQuantity * (1 - s.UnitPriceDiscountPct)) AS TotalSales,
    SUM(CAST(p.StandardCost AS DECIMAL(10,2))
        * s.OrderQuantity) AS ProductionCost,
    SUM((CAST(p.`Unit price` AS DECIMAL(10,2))
        - CAST(p.StandardCost AS DECIMAL(10,2)))
        * s.OrderQuantity * (1 - s.UnitPriceDiscountPct)) AS TotalProfit,
    SUM(s.OrderQuantity) AS TotalQuantity,
    COUNT(DISTINCT s.CustomerKey) AS TotalCustomers
FROM fact_internet_sales_union s
JOIN `dimproduct csv` p
ON s.ProductKey = p.ProductKey;

