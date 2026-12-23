SELECT 
    COUNT (*) as total_rows, 
	COUNT (DISTINCT order_id) AS unique_orders,
	COUNT(*) FILTER (WHERE order_purchase_timestamp IS NULL) AS null_purchase_dates,
	MIN (order_purchase_timestamp) AS min_date,  
	MAX (order_purchase_timestamp) AS max_date 
FROM orders 
