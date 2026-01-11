with orders as (

    select * from {{ ref('stg_orders') }}

),

lineitem as (

    select * from {{ ref('stg_lineitem') }}

),

order_rollup as (

    select
        order_key,
        sum(extended_price * (1 - discount)) as net_item_revenue,
        sum(quantity) as total_quantity,
        min(ship_date) as first_ship_date,
        max(ship_date) as last_ship_date

    from lineitem
    group by 1

),

final as (

    select
        o.order_key,
        o.customer_key,
        o.order_date,
        o.order_status,
        o.order_priority,
        o.total_price,

        r.net_item_revenue,
        r.total_quantity,
        r.first_ship_date,
        r.last_ship_date,

        datediff('day', o.order_date, r.first_ship_date) as days_to_first_ship

    from orders o
    left join order_rollup r
        on o.order_key = r.order_key

)

select * from final
