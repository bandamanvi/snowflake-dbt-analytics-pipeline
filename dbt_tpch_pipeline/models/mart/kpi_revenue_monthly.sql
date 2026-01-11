with orders as (
    select * from {{ ref('fct_orders') }}
)

select
    date_trunc('month', order_date) as order_month,
    count(*) as orders,
    sum(total_price) as total_order_value,
    sum(coalesce(net_item_revenue, 0)) as net_item_revenue
from orders
group by 1
order by 1
