with users as (

    select * from {{ ref('stg_users') }}

)

select
    user_id,
    account_id,
    role,
    email,
    joined_at,
    last_active_at
from users