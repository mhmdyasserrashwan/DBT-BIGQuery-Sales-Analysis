{{
    config(
        materialized='view'
    )
}}


select 
    order_id,
    product_name,
    amount,
    country,
    order_date,
    {{ dynamic_partition('order_date', 'month') }}
from  salesanalytics-475117.sales_ds.raw_sales