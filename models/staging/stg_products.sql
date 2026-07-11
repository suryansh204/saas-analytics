with source as (
    select * from {{ source('raw', 'products') }}
),

cleaned as (
    select
        product_id,                                     
        product_name,                   
        category,                      
        coalesce(monthly_price, 0)            as monthly_price  -- null price = 0 so revenue sums don't break
    from source
)

select * from cleaned