

select 
    country, 
    product_name,
    count(order_id) as total_orders,
    sum(amount) as revenue,
    {{ dynamic_partition('order_date', 'month') }}
from {{ ref('stg_sales') }}
group by 1,2,5