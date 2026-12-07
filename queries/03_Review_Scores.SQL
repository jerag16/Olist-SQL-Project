-- Join days late to each order's review score (1-5 stars).
SELECT
  o.order_id,
  DATE_DIFF(
    DATE(o.order_delivered_customer_date),
    DATE(o.order_estimated_delivery_date),
    DAY
  ) AS days_late,
  r.review_score
FROM `olist.orders` AS o 
JOIN `olist.reviews` AS r 
  ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
LIMIT 20;
