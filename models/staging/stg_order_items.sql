with source as (
    select * from {{ source('snowflake_raw', 'order_items') }}
),

renamed as (
    select
        id as order_item_id,
        order_id,
        product_id,
        quantity::integer as quantity, 
        unit_price::float as unit_price ,
        (quantity::integer * unit_price::float) as total_item_price
    from source
)

select * from renamed