with source as (
    select * from {{ source('snowflake_raw', 'products') }}
),

renamed as (
    select
        id as product_id,
        name as product_name,
        category as product_category,
        price::float as unit_price 
    from source
)

select * from renamed