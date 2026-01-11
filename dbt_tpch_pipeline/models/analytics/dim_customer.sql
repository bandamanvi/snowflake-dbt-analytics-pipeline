with customers as (

    select * from {{ ref('stg_customer') }}

),

nation as (

    select
        N_NATIONKEY as nation_key,
        N_NAME      as nation_name,
        N_REGIONKEY as region_key
    from {{ source('tpch_raw', 'RAW_NATION') }}

),

region as (

    select
        R_REGIONKEY as region_key,
        R_NAME      as region_name
    from {{ source('tpch_raw', 'RAW_REGION') }}

),

final as (

    select
        c.customer_key,
        c.customer_name,
        c.market_segment,
        c.account_balance,
        n.nation_name,
        r.region_name

    from customers c
    left join nation n
        on c.nation_key = n.nation_key
    left join region r
        on n.region_key = r.region_key

)

select * from final
