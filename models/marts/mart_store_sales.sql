
{{ config(materialized='table') }}

with sales as (
select * from {{ ref('stg_sales') }}
),
stores as (
select * from {{ ref('stg_store_master') }}
)
select
sales.store_id,
stores.store_name,
stores.region,
stores.store_type,
count(distinct sales.order_id) as order_count,
sum(sales.quantity) as quantity_sold,
sum(sales.sales_amount) as total_sales_amount
from sales
left join stores on sales.store_id = stores.store_id
group by 1, 2, 3, 4
