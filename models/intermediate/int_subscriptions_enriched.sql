with subscriptions as (

    select * from {{ ref('stg_subscriptions') }}

),

products as (

    select * from {{ ref('stg_products') }}

),

enriched as (

    select
        s.subscription_id,
        s.account_id,
        s.product_id,
        s.status,
        s.start_date,
        s.end_date,

        -- price pulled from products (renamed so it's clearly the subscription's price,
        -- not to be confused with the catalogue list price)
        p.monthly_price                                    as subscription_monthly_price,

        -- churn flag: definition lives here in one place
        case when s.status = 'cancelled' then true else false end as is_churned,

        -- only active subs contribute; trials/cancelled = 0
        case when s.status = 'active' then p.monthly_price else 0 end as recurring_revenue

    from subscriptions s
    left join products p
        on s.product_id = p.product_id

)

select * from enriched