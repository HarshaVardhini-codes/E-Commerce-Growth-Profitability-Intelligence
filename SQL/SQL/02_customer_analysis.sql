
-- =====================================================
-- PROJECT: E-Commerce Growth & Profitability Intelligence
-- FILE: 02_customer_analysis.sql
-- PURPOSE: Customer behaviour and segmentation
-- =====================================================

-- 1. TOP 5 CUSTOMERS BY DELIVERED SPENDING

SELECT
    c.customer_id,
    c.first_name,
    c.city,
    c.loyalty_tier,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total) AS total_spent
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY
    c.customer_id,
    c.first_name,
    c.city,
    c.loyalty_tier
ORDER BY total_spent DESC
LIMIT 5;


-- 2. REPEAT CUSTOMER RATE

SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE order_count > 1) AS repeat_customers,
    ROUND(
        COUNT(*) FILTER (WHERE order_count > 1) * 100.0
        / COUNT(*), 2
    ) AS repeat_customer_percentage
FROM (
    SELECT customer_id, COUNT(*) AS order_count
    FROM orders
    WHERE status = 'delivered'
    GROUP BY customer_id
);


-- 3. REVENUE BY LOYALTY TIER

SELECT
    COALESCE(c.loyalty_tier, 'Unknown') AS loyalty_tier,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.total), 2) AS total_revenue,
    ROUND(AVG(o.total), 2) AS average_order_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY COALESCE(c.loyalty_tier, 'Unknown')
ORDER BY total_revenue DESC;


-- 4. REVENUE BY CITY

SELECT
    c.city,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.total), 2) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.status = 'delivered'
GROUP BY c.city
ORDER BY total_revenue DESC;
