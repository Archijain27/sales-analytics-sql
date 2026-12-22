-- Northwind Sales Analytics
-- Database: PostgreSQL
-- Dataset: Northwind
--
-- Revenue includes the order-detail discount:
-- unit_price * quantity * (1 - discount)

-- Q1. Top 10 customers by revenue
SELECT
    c.company_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount))::numeric, 2)
        AS total_revenue
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY c.company_name
ORDER BY total_revenue DESC
LIMIT 10;


-- Q2. Revenue by month
SELECT
    DATE_TRUNC('month', o.order_date)::date AS order_month,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount))::numeric, 2)
        AS monthly_revenue
FROM orders AS o
JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY order_month;


-- Q3. Best-selling categories
-- Units sold are calculated using SUM(quantity).
SELECT
    c.category_name,
    SUM(od.quantity) AS units_sold,
    ROUND(SUM(od.unit_price * od.quantity * (1 - od.discount))::numeric, 2)
        AS category_revenue
FROM order_details AS od
JOIN products AS p
    ON od.product_id = p.product_id
JOIN categories AS c
    ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY units_sold DESC;


-- Q4. Average shipping delay against required date, in days
-- Positive = shipped after required date; negative = shipped early.
-- Northwind does not contain a customer-delivered timestamp, so shipped_date
-- is used as the available fulfillment timestamp.
SELECT
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM (o.shipped_date - o.required_date)) / 86400.0
        )::numeric,
        2
    ) AS avg_shipping_delay_days
FROM orders AS o
WHERE o.shipped_date IS NOT NULL
  AND o.required_date IS NOT NULL;


-- Q5. Orders by customer state/region
-- Northwind's customers.region field contains state/province values where
-- available; many customer records have NULL region values.
SELECT
    COALESCE(c.region, 'Not specified') AS customer_state_region,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM customers AS c
JOIN orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.region
ORDER BY total_orders DESC;
