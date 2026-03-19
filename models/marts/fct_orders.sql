with orders as (
    select * from {{ ref('stg_orders') }}
),

order_items as (
    select * from {{ ref('stg_order_items') }}
),

final as (
    select
        orders.order_id,
        orders.customer_id,
        orders.order_date,
        orders.order_status,
        sum(order_items.total_item_price) as total_amount
    from orders
    left join order_items on orders.order_id = order_items.order_id
    group by 1, 2, 3, 4
)

select * from final