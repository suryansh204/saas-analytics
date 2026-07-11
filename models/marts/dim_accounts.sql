with accounts as (

    select * from {{ ref('stg_accounts') }}

)

select
    account_id,
    account_name,
    plan_tier,
    mrr,
    country,
    signed_up_at
from accounts