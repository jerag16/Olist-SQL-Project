-- Orders and 1-2 star reviews for each day early or late, by state (feeds the dashboard line).
WITH delivered_orders AS (
    SELECT
      o.order_id,
      c.customer_state AS state,
      DATE_DIFF(DATE(o.order_delivered_customer_date),
                DATE(o.order_estimated_delivery_date), DAY) AS days_late,
      r.review_score
    FROM `olist.orders` AS o
    JOIN `olist.customers` AS c ON o.customer_id = c.customer_id
    JOIN `olist.reviews` AS r ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
)

SELECT
  state,
  days_late,
  COUNT(*) AS num_orders,
  COUNTIF(review_score <= 2) AS bad_reviews
FROM delivered_orders
WHERE days_late BETWEEN -20 AND 20
GROUP BY state, days_late
ORDER BY state, days_late;
