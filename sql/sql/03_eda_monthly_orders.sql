SELECT 
    DATE_TRUNC('month', order_purchase_timestamp) AS order_month,
	COUNT(order_id) AS total_month_order	
FROM orders
GROUP BY order_month 
ORDER BY order_month ASC
