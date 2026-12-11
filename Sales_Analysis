-- ==========================================
-- SALES ANALYSIS OCTOBER - DECEMBER 2026
-- Database: october_2026_sales
-- Table: sales_orders
-- Records: 70
-- ==========================================
USE october_2026_sales;

-- ------------------------------------------
-- 1. DATA VALIDATION
-- ------------------------------------------

SELECT
    COUNT(*) AS total_records,
    SUM(region IS NULL) AS missing_regions,
    SUM(sales_rep IS NULL) AS unassigned_sales_reps
FROM sales_orders;


-- ------------------------------------------
-- 2. REGIONAL SALES PERFORMANCE
-- ------------------------------------------

SELECT
    region,
    COUNT(*) AS order_count,
    ROUND(SUM(quantity * unit_price), 2) AS gross_revenue
FROM sales_orders
GROUP BY region
ORDER BY total_revenue DESC;


-- ------------------------------------------
-- 3. REVENUE AFTER DISCOUNTS
-- ------------------------------------------

SELECT
    region,
    ROUND(SUM(quantity * unit_price), 2) AS gross_revenue,
    ROUND(SUM(quantity * unit_price * (1 - discount_rate)), 2) AS net_revenue
FROM sales_orders
GROUP BY region
ORDER BY net_revenue DESC;


-- ------------------------------------------
-- 4. AVERAGE ORDER VALUE
-- ------------------------------------------

SELECT
    region,
    COUNT(*) AS order_count,
    ROUND(SUM(quantity * unit_price * (1 - discount_rate)), 2) AS net_revenue,
    ROUND(AVG(quantity * unit_price * (1 - discount_rate)), 2) AS average_order_value
FROM sales_orders
GROUP BY region
ORDER BY average_order_value DESC;


-- ------------------------------------------
-- 5. PRODUCT PERFORMANCE
-- ------------------------------------------

SELECT
    product,
    SUM(quantity) AS units_sold,
    ROUND(SUM(quantity * unit_price), 2) AS gross_revenue,
    ROUND(SUM(quantity * unit_price * (1 - discount_rate)), 2) AS net_revenue
FROM sales_orders
GROUP BY product
ORDER BY net_revenue DESC;

-------------------------------------------
-- 6. MONTHLY SALES PERFORMANCE
-------------------------------------------


SELECT 
DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
COUNT(*) AS order_count,
ROUND(SUM(quantity * unit_price), 2) AS gorss revenue,    
ROUND(SUM(quantity * unit_price * (1 - discount_rate)), 2) AS net_revenue,
ROUND(AVG(quantity * unit_price * (1 - discount_rate)), 2) AS average_order_value
FROM sales_orders
GROUP BY sales_month
ORDER BY sales_month;

-------------------------------------------
-- 7. SALES REPRESENTATIVE PERFORMANCE
-------------------------------------------

SELECT
    COALESCE(sales_rep, 'Unassigned') AS sales_rep,
    COUNT(*) AS order_count,
    ROUND(SUM(quantity * unit_price), 2) AS gross_revenue,
    ROUND(SUM(quantity * unit_price * (1 - discount_rate)), 2) AS net_revenue,
    ROUND(AVG(quantity * unit_price * (1 - discount_rate)), 2) AS average_order_value
FROM sales_orders
GROUP BY sales_rep
ORDER BY net_revenue DESC;

-- ------------------------------------------
-- 8. AVERAGE SELLING PRICE BY PRODUCT
-- ------------------------------------------

SELECT
    product,
    SUM(quantity) AS units_sold,
    ROUND(SUM(quantity * unit_price * (1 - discount_rate)) / SUM(quantity), 2) AS average_net_price_per_unit
FROM sales_orders
GROUP BY product
ORDER BY average_selling_price DESC;

-- ------------------------------------------
-- 9. MONTHLY PRODUCT PERFORMANCE
-- ------------------------------------------

SELECT
    product,
    DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
    SUM(quantity) AS units_sold,
    ROUND(SUM(quantity * unit_price * (1 - discount_rate)), 2) AS net_revenue
FROM sales_orders
GROUP BY product, sales_month
ORDER BY product, sales_month;
