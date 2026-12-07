-- Average review score by delivery bin (early, on time, 1-7 days late, 8+ days late).
SELECT
  CASE
    WHEN DATE_DIFF(DATE(o.order_delivered_customer_date), DATE(o.order_estimated_delivery_date), DAY) < 0 THEN 'Early'
    WHEN DATE_DIFF(DATE(o.order_delivered_customer_date), DATE(o.order_estimated_delivery_date), DAY) = 0 THEN 'On Time'
    WHEN DATE_DIFF(DATE(o.order_delivered_customer_date), DATE(o.order_estimated_delivery_date), DAY) <=7 THEN '1-7 days late'
    ELSE '8+ days late'
  END AS delivery_status,
  COUNT(*) AS num_orders,
  ROUND(AVG(r.review_score), 2) AS avg_review_score
FROM `olist.orders` AS o 
JOIN `olist.reviews` AS r 
  ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery_status
ORDER BY MIN(DATE_DIFF(DATE(o.order_delivered_customer_date), DATE(o.order_estimated_delivery_date), DAY));
