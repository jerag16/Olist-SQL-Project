-- Step 5: Share of 1-2 star reviews by delivery bin.
-- Result: bad reviews rise from 9.2% (early) to 79.2% (8+ days late).
WITH delivered_orders AS (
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
) 

SELECT
  CASE
    WHEN days_late < 0 THEN "Early"
    WHEN days_late = 0 THEN 'On time'
    WHEN days_late <= 7 THEN '1-7 days late'
    ELSE '8+ days late'
  END AS delivery_status,
  COUNT(*) AS num_orders,
  ROUND(AVG(review_score), 2) AS avg_review_score,
  ROUND(COUNTIF(review_score <= 2) / COUNT(*) * 100, 1) AS pct_bad_reviews
FROM delivered_orders
GROUP BY delivery_status
ORDER BY MIN(days_late);
