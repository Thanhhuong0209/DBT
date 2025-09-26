with enriched as (
    select * from {{ ref('int_orders_enriched') }}
)
select
    customer_id,
    customer_name,
    count(order_id) as total_orders,
    sum(total_amount) as total_amount_spent
from enriched
group by customer_id, customer_name
order by total_amount_spent desc 