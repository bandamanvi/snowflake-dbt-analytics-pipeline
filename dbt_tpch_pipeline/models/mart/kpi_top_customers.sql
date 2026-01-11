with orders as (
    select * from {{ ref('fct_orders') }}
),
customers as (
    select * from {{ ref('dim_customer') }}
)

select
    c.customer_key,
    c.customer_name,
    c.market_segment,
    c.nation_name,
    c.region_name,
    count(*) as orders,
    sum(o.total_price) as total_order_value
from orders o
join customers c
  on o.customer_key = c.customer_key
group by 1,2,3,4,5
order by total_order_value desc
limit 50
