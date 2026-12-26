# AdventureWork: Inventory Dashboard

Dataset Source: https://learn.microsoft.com/en-us/sql/samples/adventureworks-install-configure?view=sql-server-ver17&tabs=ssms (OLTP AdventureWorks2025.bak)

AdventureWork dataset is a fictional dataset shared by Microsoft. I used this dataset because its database structure is close to a real-world business.

This inventory dashboard was created to monitor product stock levels, especially to flag products that are in:
- Low Stock
- Dead Stock (stock on hand but no sales)
- Overstock

In real life FMCG business, the stock level depends on the average monthly sales (AMS) of the past N (3/6/12) months instead of a fixed safety reorder point. This allows a flexible reorder point because it is always based on the latest product sales trend.

## Tools
- SQL Server (SSMS, T-SQL): Data extraction and preparation
- PowerBI: ETL with Power Query (native SQL queries and data transformations), data modelling and DAX

## Dashboard
<img width="1454" height="813" alt="image" src="https://github.com/user-attachments/assets/d667215a-5ecf-4772-9ba7-686aa459e38d" />


## Data Model
<img width="1149" height="796" alt="image" src="https://github.com/user-attachments/assets/80cc91d3-6771-4a0e-9cb6-c8fe4eff2f41" />

## Possible Improvement & Complexity:
1) Purchase Order: In real life scenario, some low stock products may already have a purchase order created, with the goods on the way from vendor. Thus, the "low stock" status could be misleading if PO is not included into consideration. (This is not shown in this dashboard because purchase order data in AdventureWorks dataset does not make sense and could not be shown appropriately in a dashboard)
2) SKUs: Each product can have different batches of SKUs. (AdventureWorks does not break products down into different SKUs)
3) Location diversity: In real world business, stock stored in each specific location is recorded properly. Even damage or expired goods returned to a specific location are properly recorded. The business should be aware of the current stock quantity in each location.
4) Division or permission diversity: When managing a company, it is common to set up access permission. For example, Department A may only view certain products that are stored in certain warehouse or locations. To store this permission data, there might be `product_division` and `location_division` tables to map the permission, which increases the complexity of the data model. A bridge table might be used in the data model in this case.
