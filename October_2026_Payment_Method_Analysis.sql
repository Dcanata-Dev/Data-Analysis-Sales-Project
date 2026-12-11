-- ==========================================
-- PAYMENT METHOD ANALYSIS
-- Database: october_2026_sales
-- Table: sales_orders
-- Records: 70
-- ==========================================

USE october_2026_sales;

-- ------------------------------------------
-- 1. PAYMENT METHOD PERFORMANCE
-- ------------------------------------------

SELECT
    payment_method,
    COUNT(*) AS transaction_count,
    ROUND(SUM(quantity * unit_price * (1 - discount_rate)), 2) AS net_revenue
FROM sales_orders
GROUP BY payment_method
ORDER BY net_revenue DESC;


-- ------------------------------------------
-- 2. AVERAGE TRANSACTION VALUE BY PAYMENT METHOD
-- ------------------------------------------

SELECT
    payment_method,
    COUNT(*) AS transaction_count,
    ROUND(AVG(quantity * unit_price * (1 - discount_rate)), 2) AS average_transaction_value
FROM sales_orders
GROUP BY payment_method
ORDER BY average_transaction_value DESC;
