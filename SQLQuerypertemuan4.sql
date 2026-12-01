SELECT
	d.Name as DepartmentName,
	s.Name as ShiftName 
FROM HumanResources.Department AS d
CROSS JOIN HumanResources.Shift AS s;

SELECT * FROM HumanResources.Department;
SELECT * FROM HumanResources.shift;



SELECT
	p.NAME AS ProductName,
	pc.name AS CategoryName
FROM Production.Product AS p
JOIN Production.ProductSubcategory AS ps
	ON p.ProductSubcategoryID = ps.ProductSubcategoryID
JOIN Production.ProductCategory AS pc
	ON ps.ProductCategoryID = pc.ProductCategoryID;

SELECT * FROM Production.Product
SELECT * FROM Production.ProductSubCategory;



SELECT
	p.Name,
	od.OrderQty,
	c.Category
FROM Sales.SalesOrderDetail AS od
JOIN Production.Product AS p ON od.ProductID = p.ProductID
join (VALUES (1,10,'small'),(11,100,'large')) as c(MinQ, MaxQ, Category)
	on od.OrderQty between c.MinQ AND c.MaxQ



select
	od.SalesOrderID,
	sop.CardType
from Sales.SalesOrderDetail as od
Join Sales.SpecialOfferProduct as sop
	on od.ProductID = sop.SpecialOfferID

select
	ps.name as Subcategory,
	top.Products.name,
	top.Products.ListPrice
from Production.ProductSubcategory as ps
cross Apply (
	select top (3) Name Listprice
	From Production.Product
	where ProductSubcategoryID = ps.ProductSubcategoryID -- Werelasi
	order by ListPrice