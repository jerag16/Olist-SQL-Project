-- Late rate and bad-review rate by customer state.
-- The HAVING line (100+ orders) was used in the analysis and removed for the dashboard map.
WITH delivered_orders AS (
  SELECT
    o.order_id,
    c.customer_state AS state,
    DATE_DIFF(DATE(o.order_delivered_customer_date),
              DATE(o.order_estimated_delivery_date), DAY) AS days_late,
    r.review_score
  FROM `olist.orders` AS o
  JOIN `olist.reviews` AS r ON o.order_id = r.order_id
  JOIN `olist.customers` AS c ON o.customer_id = c.customer_id
  WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
)

SELECT 
  state, 
  COUNT(*) AS num_orders, 
  COUNTIF(days_late > 0) AS late_orders, 
  ROUND(COUNTIF(days_late > 0) / COUNT(*) * 100, 1) AS pct_late,
  ROUND(AVG(review_score), 2) AS avg_review_score,
  ROUND(COUNTIF(review_score <= 2) / COUNT(*) *100, 1) AS pct_bad_reviews
FROM delivered_orders
GROUP BY state
--HAVING COUNT(*) >= 100
ORDER BY pct_late DESC; 
