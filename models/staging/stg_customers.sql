with source as (
    select * from {{ source('raw', 'customers') }}
),
renamed as (
    select
        customer_id,
        customer_name,
        customer_email
    from source
)
select * from renamed 