with events as (

    select * from {{ ref('stg_events') }}

)

select
    event_id,           -- the grain: one row per event
    user_id,            -- FK → dim_users (who did it)
    account_id,         -- FK → dim_accounts (which customer)
    event_type,         -- what kind of action
    event_at            -- when it happened
from events