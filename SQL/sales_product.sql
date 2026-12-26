DECLARE @Today datetime = '2025-07-01'; -- in this project, we assume today is 2025-07-01

SELECT
	FORMAT(h.OrderDate, 'yyyy-MM') as ym,
	d.ProductID,
	sum(d.OrderQty) qty,
	sum(d.LineTotal) net_sales
  FROM [AdventureWorks2025].[Sales].[SalesOrderDetail] d
  left join AdventureWorks2025.Sales.SalesOrderHeader h on h.SalesOrderID = d.SalesOrderID
  where 
	h.status = 5 and 
	h.OrderDate >= FORMAT(DATEADD(MONTH, -12, @Today), 'yyyy-MM-01')
group by FORMAT(h.OrderDate, 'yyyy-MM'), d.ProductID
