-- товары, цена которых меньше средней цены всех товаров:
SELECT
    p.id          AS product_id,
    p.name        AS product_name,
    p.price
FROM products p
WHERE p.price < (SELECT AVG(price) FROM products);

-- пользователи, у которых есть хотя бы один заказ со статусом PAID:
SELECT
    u.id    AS user_id,
    u.name  AS user_name,
    u.email
FROM users u
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.user_id = u.id       
      AND o.status = 'PAID'
);

-- пользователи, у которых нет ни одного заказа:
SELECT
    u.id    AS user_id,
    u.name  AS user_name,
    u.email
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.user_id = u.id
);

-- товары, которые хотя бы раз встречались в order_items:
SELECT
    p.id    AS product_id,
    p.name  AS product_name,
    p.price
FROM products p
WHERE p.id IN (
    SELECT product_id
    FROM order_items
);

-- заказы, сумма которых больше 10000:
SELECT
    order_id,
    order_total
FROM (
    SELECT
        o.id AS order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.id
    GROUP BY o.id
) AS totals
WHERE order_total > 10000;

-- пользователи и количество их заказов через коррелированный подзапрос в SELECT:
SELECT
    u.id   AS user_id,
    u.name AS user_name,
    (
        SELECT COUNT(*)
        FROM orders o
        WHERE o.user_id = u.id
    ) AS orders_count
FROM users u;

-- товары, по которым суммарно продано больше, чем среднее количество продаж на товар:
SELECT
    oi.product_id,
    SUM(oi.quantity) AS total_quantity
FROM order_items oi
GROUP BY oi.product_id
HAVING SUM(oi.quantity) > (
    SELECT SUM(qty) / COUNT(*)
    FROM (
        SELECT SUM(quantity) AS qty
        FROM order_items
        GROUP BY product_id
    ) AS per_product
);

-- заказы, у которых сумма выше средней суммы заказа:
SELECT
    order_id,
    order_total
FROM (
    SELECT
        o.id AS order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.id
    GROUP BY o.id
) AS totals
WHERE order_total > (
    SELECT AVG(order_total)
    FROM (
        SELECT
            o.id AS order_id,
            SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
        JOIN order_items oi ON oi.order_id = o.id
        GROUP BY o.id
    ) AS sums_for_avg
);
