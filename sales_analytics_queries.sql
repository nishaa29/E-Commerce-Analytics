-- E-Commerce Sales Analytics Queries
-- Dialect: MySQL
-- Focus Area: Sales Performance (Revenue, Orders, Average Order Value (AOV), Sales Growth)

USE ecommerce_analytics;

-- =========================================================================
-- KPI 1: Overall Performance Summary (Total Revenue, Orders, Products Sold, AOV)
-- =========================================================================
SELECT 
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_items_sold,
    SUM(oi.quantity * oi.unit_price) AS total_revenue,
    SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id) AS average_order_value (AOV)
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled';


-- =========================================================================
-- KPI 2: Monthly Sales Performance & MoM Revenue Growth
-- =========================================================================
WITH MonthlySales AS (
    SELECT 
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        COUNT(DISTINCT o.order_id) AS order_count,
        SUM(oi.quantity * oi.unit_price) AS monthly_revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status != 'Cancelled'
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT 
    sales_month,
    order_count,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY sales_month) AS previous_month_revenue,
    ((monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY sales_month)) / LAG(monthly_revenue) OVER (ORDER BY sales_month)) * 100 AS mom_growth_percentage
FROM MonthlySales;


-- =========================================================================
-- KPI 3: Sales Performance by Product Category
-- =========================================================================
SELECT 
    c.category_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity) AS total_items_sold,
    SUM(oi.quantity * oi.unit_price) AS category_revenue,
    ROUND((SUM(oi.quantity * oi.unit_price) / (SELECT SUM(quantity * unit_price) FROM order_items join orders on orders.order_id = order_items.order_id where orders.status != 'Cancelled')) * 100, 2) AS revenue_share_percentage
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
WHERE o.status != 'Cancelled'
GROUP BY c.category_id, c.category_name
ORDER BY category_revenue DESC;


-- =========================================================================
-- KPI 4: Top 5 Best-Selling Products by Revenue
-- =========================================================================
SELECT 
    p.product_name,
    c.category_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.unit_price) AS product_revenue
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
WHERE o.status != 'Cancelled'
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY product_revenue DESC
LIMIT 5;


-- =========================================================================
-- KPI 5: Sales Performance by Customer Segment (One-time vs Repeat Buyers)
-- =========================================================================
WITH CustomerOrderStats AS (
    SELECT 
        customer_id,
        COUNT(order_id) AS order_count,
        SUM(order_value) AS total_spent
    FROM (
        SELECT 
            o.customer_id,
            o.order_id,
            SUM(oi.quantity * oi.unit_price) AS order_value
        FROM orders o
        JOIN order_items oi ON o.order_id = oi.order_id
        WHERE o.status != 'Cancelled'
        GROUP BY o.customer_id, o.order_id
    ) t1
    GROUP BY customer_id
),
CustomerSegmentation AS (
    SELECT 
        customer_id,
        CASE 
            WHEN order_count = 1 THEN 'One-time Customer'
            ELSE 'Repeat Customer'
        END AS customer_segment,
        total_spent
    FROM CustomerOrderStats
)
SELECT 
    customer_segment,
    COUNT(customer_id) AS customer_count,
    SUM(total_spent) AS segment_revenue,
    AVG(total_spent) AS average_lifetime_spent
FROM CustomerSegmentation
GROUP BY customer_segment;


-- =========================================================================
-- KPI 6: Regional/State Sales Performance Analysis
-- =========================================================================
SELECT 
    o.shipping_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS state_revenue,
    AVG(oi.quantity * oi.unit_price) AS average_order_value_by_state
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status != 'Cancelled'
GROUP BY o.shipping_state
ORDER BY state_revenue DESC;
