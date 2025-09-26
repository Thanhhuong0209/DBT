select
    customer_id,
    count(order_id) as total_orders,
    min(order_date) as first_order,
    max(order_date) as last_order
from {{ ref('int_orders_with_customer') }}
group by customer_id 