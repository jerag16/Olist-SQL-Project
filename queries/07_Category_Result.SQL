-- Check whether the drop holds across the top 10 product categories.
-- Each order is tagged with the category of its first item.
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
), 

order_category AS ( 
  SELECT
    oi.order_id,
    p.product_category_name AS category
  FROM `olist.order_items` AS oi
  JOIN `olist.products` AS p ON oi.product_id = p.product_id
  WHERE oi.order_item_id = 1 
)

SELECT 
  c.category,
  COUNT(*) AS num_orders,
  COUNTIF(d.days_late > 0) AS late_orders,
  ROUND(AVG(IF(d.days_late <= 0, d.review_score, NULL)), 2) AS avg_not_late,
  ROUND(AVG(IF(d.days_late > 0, d.review_score, NULL)), 2) AS avg_late, 
  ROUND(AVG(IF(d.days_late <= 0, d.review_score, NULL))
      - AVG(IF(d.days_late > 0, d.review_score, NULL)), 2) AS score_drop
FROM delivered_orders AS d
JOIN order_category AS c ON d.order_id = c.order_id
GROUP BY c.category
ORDER BY num_orders DESC
LIMIT 10; 
