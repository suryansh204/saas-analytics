with subscriptions as (

    select * from {{ ref('int_subscriptions_enriched') }}

)

select
    subscription_id,                -- the grain: one row per subscription
    account_id,                     -- FK → dim_accounts (whose)
    product_id,                     -- FK → dim_products (which product)
    status,
    start_date,
    end_date,
    subscription_monthly_price,     -- the product's price on this subscription
    recurring_revenue,              -- safe-to-sum revenue (0 for non-active or trials)
    is_churned                      -- churn flag
from subscriptions