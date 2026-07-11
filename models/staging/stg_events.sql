with source as (
    select * from {{ source('raw', 'events') }}
),

cleaned as (
    select
        event_id,                                       
        user_id,                                        
        account_id,                                     
        trim(event_type) as event_type,   
        occurred_at      as event_at
    from source
)

select * from cleaned