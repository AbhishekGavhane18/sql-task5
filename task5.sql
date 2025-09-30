USE ecommerce_db;

-- 1) INNER JOIN: Users with their orders
SELECT u.user_id, u.first_name, o.order_id, o.total_amount
FROM users u
INNER JOIN orders o ON u.user_id = o.user_id;

-- 2) LEFT JOIN: Show all users, even those without orders
SELECT u.user_id, u.first_name, o.order_id, o.total_amount
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id;

-- 3) RIGHT JOIN: Show all orders, even if no matching user (rare, but demo)
SELECT u.user_id, u.first_name, o.order_id, o.total_amount
FROM users u
RIGHT JOIN orders o ON u.user_id = o.user_id;

-- 4) FULL OUTER JOIN (not supported in MySQL directly)
-- Simulated with UNION of LEFT and RIGHT JOIN
SELECT u.user_id, u.first_name, o.order_id, o.total_amount
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
UNION
SELECT u.user_id, u.first_name, o.order_id, o.total_amount
FROM users u
RIGHT JOIN orders o ON u.user_id = o.user_id;

-- 5) JOIN across 3 tables: Orders with user names and product names
SELECT o.order_id, u.first_name, p.name AS product, oi.quantity, oi.subtotal
FROM orders o
JOIN users u ON o.user_id = u.user_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id;

-- 6) CROSS JOIN (cartesian product)
SELECT u.first_name, p.name AS product
FROM users u
CROSS JOIN products p
LIMIT 20;

-- 7) SELF JOIN: Users who share the same phone (demo if duplicates exist)
SELECT a.user_id, a.first_name, b.user_id AS other_user, b.first_name AS other_name, a.phone
FROM users a
JOIN users b ON a.phone = b.phone AND a.user_id <> b.user_id;
