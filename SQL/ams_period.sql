DECLARE @Today datetime = '2025-07-01'; -- in this project, we assume today is 2025-07-01

with distinct_ym as (

select
	DISTINCT FORMAT([date], 'yyyy-MM') as ym
  from [AdventureWorks2025].[dbo].[date_dimension]
  where date <= dateadd(month,-1,@Today)
),

ams3 AS (
    select '3 month' as period_label, ym
    from distinct_ym
    where ym >= FORMAT(DATEADD(MONTH, -3, @Today), 'yyyy-MM')
),

ams6 as (
    select '6 month' as period_label, ym
    from distinct_ym
    where ym >= FORMAT(DATEADD(MONTH, -6, @Today), 'yyyy-MM')
),

ams12 as (
    select '12 month' as period_label, ym
    from distinct_ym
    where ym >= FORMAT(DATEADD(MONTH, -12, @Today), 'yyyy-MM')
)

select period_label , ym from ams3

union all

select period_label , ym from ams6

union all

select period_label, ym from ams12
