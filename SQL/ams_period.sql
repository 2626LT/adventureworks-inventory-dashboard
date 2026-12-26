DECLARE @Today datetime = '2025-07-01'; -- in this project, we assume today is 2025-07-01

with distinct_ym as (

SELECT
	DISTINCT FORMAT([date], 'yyyy-MM') as ym
  FROM [AdventureWorks2025].[dbo].[date_dimension]
  where date <= @Today
),

ams3 AS (
    SELECT '3 month' as period_label, ym
    FROM distinct_ym
    WHERE ym >= FORMAT(DATEADD(MONTH, -3, @Today), 'yyyy-MM')
),

ams6 as (
    SELECT '6 month' as period_label, ym
    FROM distinct_ym
    WHERE ym >= FORMAT(DATEADD(MONTH, -6, @Today), 'yyyy-MM')
),

ams12 as (
    SELECT '12 month' as period_label, ym
    FROM distinct_ym
    WHERE ym >= FORMAT(DATEADD(MONTH, -12, @Today), 'yyyy-MM')
)

select period_label , ym from ams3

union all

select period_label , ym from ams6

union all

select period_label, ym from ams12
