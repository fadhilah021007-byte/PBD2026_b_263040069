SELECT Name, ListPrice
FROM Product
WHERE ListPrice > (SELECT AVG(ListPrice) FROM Product);

SELECT CustomerID FROM Customer c
WHERE NOT EXISTS (
 SELECT 1 FROM SalesOrder s WHERE s.CustomerID = c.CustomerID);

SELECT Name, ListPrice, ProductCategoryID
FROM Product p1
WHERE ListPrice = (
 SELECT MAX(ListPrice)
 FROM Product p2
 WHERE p2.ProductCategoryID = p1.ProductCategoryID);

 SELECT AVG(OrderTotal)
FROM (
 SELECT SalesOrderID, SUM(LineTotal) as OrderTotal
 FROM SalesOrderDetail
 GROUP BY SalesOrderID
) AS SubTable;

WITH SalesStats AS (
 SELECT SalesPersonID, SUM(TotalDue) as TotalSales
 FROM SalesOrder
 WHERE SalesPersonID IS NOT NULL
 GROUP BY SalesPersonID
)
SELECT * FROM SalesStats WHERE TotalSales > 1000000;

WITH Sales23 AS (
 SELECT SUM(TotalDue) as Total FROM SalesOrder WHERE
YEAR(OrderDate) = 2023
), Sales24 AS (
 SELECT SUM(TotalDue) as Total FROM SalesOrder WHERE
YEAR(OrderDate) = 2024
)
SELECT Sales23.Total as Sales2023, Sales24.Total as Sales2024
FROM Sales23, Sales24;

SELECT CustomerID FROM SalesOrder WHERE YEAR(OrderDate) = 2022
INTERSECT
SELECT CustomerID FROM SalesOrder WHERE YEAR(OrderDate) = 2023;

SELECT ProductID FROM Product
EXCEPT
SELECT ProductID FROM SalesOrderDetail;

SELECT YEAR(OrderDate) as Year, MONTH(OrderDate) as Month,
SUM(TotalDue) as Total
FROM SalesOrder
GROUP BY ROLLUP(YEAR(OrderDate), MONTH(OrderDate));

SELECT ProductID, LocationID, SUM(Quantity)
FROM ProductInventory
GROUP BY CUBE(ProductID, LocationID);

SELECT
 CASE WHEN GROUPING(YEAR(OrderDate)) = 1 THEN 'Grand Total' ELSE
CAST(YEAR(OrderDate) AS VARCHAR) END as Year,
 SUM(TotalDue)
FROM SalesOrder
GROUP BY ROLLUP(YEAR(OrderDate));

SELECT YEAR(OrderDate), CustomerID, SUM(TotalDue)
FROM SalesOrder
WHERE YEAR(OrderDate) = 2023
GROUP BY GROUPING SETS ( (YEAR(OrderDate)), (CustomerID) );