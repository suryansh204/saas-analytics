with source as (
    select * from {{ source('raw', 'users') }}
),

cleaned as (
    select
        user_id,                                        -- key: not_null test
        account_id,                                     -- FK: not_null + relationships test
        lower(trim(email))                    as email,     -- for duplic
        coalesce(trim(role), 'Unknown')       as role,         
        created_at                            as joined_at,
        last_active_at
    from source
)

select * from cleaned