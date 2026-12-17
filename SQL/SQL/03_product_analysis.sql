-- 1. Product Performance Analysis
-- Objective: Calculate units sold and revenue for each product.

SELECT
    products.product_id,
    products.name AS product_name,
    products.category,
    SUM(order_items.quantity) AS total_units_sold,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue

FROM order_items

JOIN products
    ON order_items.product_id = products.product_id

GROUP BY
    products.product_id,
    products.name,
    products.category

ORDER BY
    total_revenue DESC;

-- 2. Category Performance Analysis

SELECT
    products.category,
    COUNT(DISTINCT products.product_id) AS total_products,
    SUM(order_items.quantity) AS total_units_sold,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue

FROM order_items

JOIN products
    ON order_items.product_id = products.product_id

GROUP BY
    products.category

ORDER BY
    total_revenue DESC;

-- 3. Identify Products With No Sales

SELECT
    products.product_id,
    products.name AS product_name,
    products.category

FROM products

LEFT JOIN order_items
    ON products.product_id = order_items.product_id

WHERE order_items.product_id IS NULL;


-- 4. Average Revenue Per Unit by Product

SELECT
    products.name AS product_name,
    products.category,
    SUM(order_items.quantity) AS total_units_sold,
    SUM(order_items.quantity * order_items.unit_price) AS total_revenue,
    ROUND(
        SUM(order_items.quantity * order_items.unit_price)
        / SUM(order_items.quantity),
        2
    ) AS average_revenue_per_unit

FROM order_items

JOIN products
    ON order_items.product_id = products.product_id

GROUP BY
    products.product_id,
    products.name,
    products.category

ORDER BY
    average_revenue_per_unit DESC;

-- 5. Top 5 Products by Units Sold

SELECT
    products.name AS product_name,
    products.category,
    SUM(order_items.quantity) AS total_units_sold

FROM order_items

JOIN products
    ON order_items.product_id = products.product_id

GROUP BY
    products.product_id,
    products.name,
    products.category

ORDER BY
    total_units_sold DESC

LIMIT 5;