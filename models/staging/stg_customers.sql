with source as (
    select * from {{ source('snowflake_raw', 'customers') }}
),

renamed as (
    select
        id as customer_id,
        name as full_name, 
        email as customer_email,
        country 
    from source
)

select * from renamed
