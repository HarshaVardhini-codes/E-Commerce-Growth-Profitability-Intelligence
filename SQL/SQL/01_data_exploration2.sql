
-- =====================================================
-- PROJECT: E-Commerce Growth & Profitability Intelligence
-- FILE: 01_data_exploration.sql
-- PURPOSE: Understand and audit the source dataset
-- DATABASE: DuckDB
-- =====================================================

-- SECTION 1: RECORD COUNTS

SELECT 'customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items;


-- SECTION 2: MISSING VALUES

SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_ids,
    COUNT(*) FILTER (WHERE city IS NULL) AS missing_cities,
    COUNT(*) FILTER (WHERE signup_date IS NULL) AS missing_signup_dates,
    COUNT(*) FILTER (WHERE loyalty_tier IS NULL) AS missing_loyalty_tiers
FROM customers;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_ids,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_ids,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_dates,
    COUNT(*) FILTER (WHERE status IS NULL) AS missing_statuses,
    COUNT(*) FILTER (WHERE total IS NULL) AS missing_totals
FROM orders;

SELECT
    COUNT(*) FILTER (WHERE product_id IS NULL) AS missing_product_ids,
    COUNT(*) FILTER (WHERE price IS NULL) AS missing_prices,
    COUNT(*) FILTER (WHERE cost IS NULL) AS missing_costs,
    COUNT(*) FILTER (WHERE units_in_stock IS NULL) AS missing_stock_values
FROM products;

SELECT
    COUNT(*) FILTER (WHERE item_id IS NULL) AS missing_item_ids,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_ids,
    COUNT(*) FILTER (WHERE product_id IS NULL) AS missing_product_ids,
    COUNT(*) FILTER (WHERE quantity IS NULL) AS missing_quantities,
    COUNT(*) FILTER (WHERE unit_price IS NULL) AS missing_unit_prices
FROM order_items;


-- SECTION 3: ORDER STATUS DISTRIBUTION

SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;


-- SECTION 4: PRODUCT STOCK CHECK

SELECT
    COUNT(*) AS total_products,
    COUNT(*) FILTER (WHERE units_in_stock = 0) AS out_of_stock,
    COUNT(*) FILTER (WHERE units_in_stock < 0) AS invalid_stock
FROM products;


-- SECTION 5: DUPLICATE PRIMARY IDs

SELECT customer_id, COUNT(*) AS occurrences
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT order_id, COUNT(*) AS occurrences
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT product_id, COUNT(*) AS occurrences
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT item_id, COUNT(*) AS occurrences
FROM order_items
GROUP BY item_id
HAVING COUNT(*) > 1;


-- SECTION 6: RELATIONSHIP CHECKS

SELECT COUNT(*) AS orders_without_customers
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*) AS items_without_orders
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT COUNT(*) AS items_without_products
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;


-- SECTION 7: INVALID BUSINESS VALUES

SELECT COUNT(*) AS invalid_product_prices
FROM products
WHERE price <= 0 OR cost < 0;

SELECT COUNT(*) AS invalid_quantities
FROM order_items
WHERE quantity <= 0;

SELECT COUNT(*) AS invalid_item_prices
FROM order_items
WHERE unit_price <= 0;

SELECT COUNT(*) AS negative_order_totals
FROM orders
WHERE total < 0;
