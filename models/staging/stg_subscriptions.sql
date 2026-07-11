with source as (
    select * from {{ source('raw', 'subscriptions') }}
)


select * from source