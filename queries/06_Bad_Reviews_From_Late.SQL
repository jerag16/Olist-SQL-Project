-- Compare late orders' share of all orders with their share of all bad reviews.
WITH delivered_orders AS (
  SELECT
    o.order_id,
    DATE_DIFF(DATE(o.order_delivered_customer_date), 
              DATE(o.order_estimated_delivery_date), DAY) AS days_late,
    r.review_score
  FROM `olist.orders` AS o 
  JOIN `olist.reviews` AS r ON o.order_id = r.order_id 
  WHERE o.order_status = 'delivered'
    AND o.order_delivered_customer_date IS NOT NULL
)

SELECT
  COUNT(*) AS total_orders,
  COUNTIF(days_late > 0) AS late_orders,
  ROUND(COUNTIF(days_late > 0 ) / COUNT(*) * 100, 1) AS pct_orders_late,
  COUNTIF(review_score <=2 ) AS total_bad_reviews,
  COUNTIF(review_score <=2 AND days_late > 0) AS late_bad_reviews,
  ROUND(COUNTIF(review_score <=2 AND days_late > 0 )
    / COUNTIF(review_score <= 2) * 100, 1) AS pct_bad_from_late
FROM delivered_orders;
