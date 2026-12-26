SELECT
        inv.[ProductID],
        sum(inv.[Quantity]) as qty
    FROM [AdventureWorks2025].[Production].[ProductInventory] inv
    left join [AdventureWorks2025].[Production].[Product] p on inv.ProductID = p.ProductID
    where FinishedGoodsFlag = 1
    group by inv.[ProductID]
