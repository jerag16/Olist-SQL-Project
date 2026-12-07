-- Calculate days late for each delivered order (actual date minus estimated date).
-- Positive = late, 0 = on time, negative = early. Some orders arrived up to 147 days early.
SELECT 
  order_id,
  DATE(order_delivered_customer_date) AS delivered_date,
  DATE(order_estimated_delivery_date) AS estimated_date,
  DATE_DIFF(
    DATE(order_delivered_customer_date),
    DATE(order_estimated_delivery_date),
    DAY
  ) AS days_late
FROM `olist.orders`
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
ORDER BY days_late ASC
LIMIT 20;
