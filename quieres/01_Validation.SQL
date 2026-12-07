SELECT COUNT (*) FROM`olist.orders`;

SELECT order_status, COUNT (*) AS num_orders
FROM `olist.orders`
GROUP BY order_status
ORDER BY num_orders DESC;
