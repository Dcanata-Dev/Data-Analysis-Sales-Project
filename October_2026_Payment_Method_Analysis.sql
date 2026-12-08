USE october_2026_sales;

SELECT
    payment_method,
    COUNT(*) AS transaction_count,
    ROUND(AVG(quantity * unit_price * (1 - discount_rate)), 2) AS average_transaction_value
FROM sales_orders
GROUP BY payment_method
ORDER BY average_transaction_value DESC;

 -- 6. Average Transaction Value by Payment Method
 
 USE october_2026_sales;
SELECT
payment_method,
COUNT(*) AS transaction_count,
ROUND(AVG(quantity * unit_price * (1 - discount_rate)), 2) AS average_transaction_value
FROM sales_orders
GROUP BY payment_method
ORDER BY average_transaction_value DESC;