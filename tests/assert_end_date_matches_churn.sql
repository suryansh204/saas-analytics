-- A subscription's end_date must be populated ONLY when it's cancelled.
-- This query returns rows that VIOLATE that rule. Zero rows = test passes.

select
    subscription_id,
    status,
    end_date
from {{ ref('fct_subscriptions') }}
where (is_churned = true and end_date is null) -- cancelled but missing an end_date (shouldn't happen)
   or (is_churned = false and end_date is not null) -- not cancelled but has an end_date (shouldn't happen)