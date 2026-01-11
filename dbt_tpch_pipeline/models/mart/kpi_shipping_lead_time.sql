with orders as (
    select * from {{ ref('fct_orders') }}
)

select
    date_trunc('month', order_date) as order_month,
    avg(days_to_first_ship) as avg_days_to_first_ship,
    percentile_cont(0.5) within group (order by days_to_first_ship) as median_days_to_first_ship
from orders
where days_to_first_ship is not null
group by 1
order by 1
