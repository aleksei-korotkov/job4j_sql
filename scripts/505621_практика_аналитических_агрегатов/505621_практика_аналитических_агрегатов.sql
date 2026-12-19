-- Задача 1. Лучшие клиенты(TOP):
SELECT
    o.customer_name,
    SUM(oi.quantity * p.price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status = 'completed'
GROUP BY o.customer_name
ORDER BY total_revenue DESC
LIMIT 2;

-- Задача 2. Фильтрация категорий(HAVING):
SELECT
    p.category,
    SUM(oi.quantity) AS total_items_sold,
    SUM(oi.quantity * p.price) AS category_revenue
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status = 'completed'
GROUP BY p.category
HAVING SUM(oi.quantity * p.price) > 30000
ORDER BY category_revenue DESC;

-- Задача 3. Ловушка среднего(CTE + AVG):
WITH items_per_order AS (
    SELECT
        oi.order_id,
        COUNT(*) AS items_count
    FROM order_items oi
    JOIN orders o ON o.order_id = oi.order_id
    WHERE o.status = 'completed'
    GROUP BY oi.order_id
)
SELECT ROUND(AVG(items_count), 2) AS avg_items_per_order
FROM items_per_order;
