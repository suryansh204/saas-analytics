with source as (
    select * from {{ source('raw', 'accounts') }}
),

cleaned as (
    select
        account_id,
        trim(account_name)                as account_name,
        coalesce(trim(plan_tier), 'Unknown')  as plan_tier,
        coalesce(mrr, 0)                  as mrr,
        coalesce(trim(country), 'Unknown')    as country,
        created_at                        as signed_up_at
    from source
)

select * from cleaned