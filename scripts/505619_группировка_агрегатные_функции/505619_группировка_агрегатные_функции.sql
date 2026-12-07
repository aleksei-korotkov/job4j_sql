-- для каждого статуса заказа вывести количество заказов:

SELECT
    status,
    COUNT(*) AS orders_count
FROM orders
GROUP BY status;

-- для каждого пользователя вывести общую сумму всех его заказов:

SELECT
    u.id AS user_id,
    u.name AS user_name,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY u.id, u.name;

/*
для каждого товара вывести: 
сколько раз этот товар встретился в строках заказа;
сколько единиц товара было продано суммарно.
*/

SELECT
    p.id AS product_id,
    p.name AS product_name,
    COUNT(oi.id) AS order_items_count,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.name;

/*
для каждого заказа вывести:
order_id,
количество строк в заказе;
итоговую сумму заказа.
*/

SELECT
    o.id AS order_id,
    COUNT(oi.id) AS items_count,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS order_total
FROM orders o
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id;

-- для каждого пользователя и для каждого статуса его заказов вывести количество таких заказов:

SELECT
    u.id AS user_id,
    u.name AS user_name,
    o.status AS status,
    COUNT(o.id) AS orders_count
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.name, o.status;

-- вывести минимальную, максимальную и среднюю цену продажи по каждому товару на основании order_items:

SELECT
    p.id AS product_id,
    p.name AS product_name,
    MIN(oi.unit_price) AS min_unit_price,
    MAX(oi.unit_price) AS max_unit_price,
    ROUND(AVG(oi.unit_price), 2) AS avg_unit_price
FROM products p
JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.name;

-- вывести пользователей и количество их заказов, включая пользователей, у которых заказов нет:

SELECT
    u.id AS user_id,
    u.name AS user_name,
    COUNT(o.id) AS orders_count
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.name;
