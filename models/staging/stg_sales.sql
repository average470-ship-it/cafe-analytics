select
    order_id,
    safe_cast(order_date as date) as order_date,
    store_id,
    product_id,
    product_name,
    category,
    quantity,
    unit_price,
    discount_amount,
    sales_amount,
    payment_method,
    customer_type
from elite-conquest-505501-d0.practice.sales
