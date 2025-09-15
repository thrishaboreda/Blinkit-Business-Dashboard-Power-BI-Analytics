SELECT 
orders.order_id,
customer.customer_id,
orders.delivery_partner_id,
order_item.product_id,
customer_feedbacks.feedback_id,
orders.order_date order_datetime,
customer.area,
customer.customer_name,
customer.customer_segment,
products.product_name,
products.category,
products.price,
order_item.quantity,
ROUND(products.price*order_item.quantity,2) Value,
delivery.promised_time,
delivery.actual_time,
delivery.delivery_time_minutes,
delivery.reasons_if_delayed,
customer_feedbacks.rating,
customer_feedbacks.feedback_text,
customer_feedbacks.sentiment  feedback_segment,
rating.Emoji,
rating.star,
category.Img,
DATE(orders.order_date) date
from
orders , customer, order_item , products , customer_feedbacks , delivery , rating , category
where 
orders.customer_id = customer.customer_id
and ROUND(order_item.order_id)=orders.order_id
and order_item.product_id=ROUND(products.product_id)
and customer_feedbacks.customer_id=orders.customer_id
and customer_feedbacks.order_id=orders.order_id
and delivery.delivery_partner_id=orders.delivery_partner_id
and delivery.order_id=orders.order_id
and customer_feedbacks.rating=rating.Rating
and products.category=category.category;
 

 
