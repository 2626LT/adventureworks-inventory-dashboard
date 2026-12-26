SELECT [ProductID]
      ,[ProductNumber]
      ,[Name]
      ,ProductModelID
      ,ProductSubcategoryID
      ,[StandardCost]
  FROM [AdventureWorks2025].[Production].[Product]
  where FinishedGoodsFlag = 1
