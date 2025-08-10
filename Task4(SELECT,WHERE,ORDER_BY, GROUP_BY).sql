-- SELECT
-- Get all columns from products
SELECT * 
FROM products;

-- Get only customer names and points
SELECT first_name, last_name, points
FROM customers;

-- Get order ID and order date from orders
SELECT order_id, order_date
FROM orders;

-- WHERE
-- Get products with price greater than 3
SELECT name, unit_price
FROM products
WHERE unit_price > 3;

-- Get customers from state 'FL'
SELECT first_name, last_name, state
FROM customers
WHERE state = 'FL';

-- Get orders placed after 2018-01-01
SELECT order_id, order_date
FROM orders
WHERE order_date > '2018-01-01';

-- ORDER BY
-- List products sorted by price (lowest first)
SELECT name, unit_price
FROM products
ORDER BY unit_price ASC;

-- List customers sorted by points (highest first)
SELECT first_name, last_name, points
FROM customers
ORDER BY points DESC;

-- List orders sorted by date (newest first)
SELECT order_id, order_date
FROM orders
ORDER BY order_date DESC;

-- GROUP BY
-- Get orders with customer names
SELECT o.order_id, o.order_date, c.first_name, c.last_name
FROM orders o
INNER JOIN customers c ON o.customer_id = c.customer_id;

-- Get order items with product names
SELECT oi.order_id, p.name AS product_name, oi.quantity, oi.unit_price
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id;

-- Get orders with shipper names
SELECT o.order_id, s.name AS shipper_name, o.shipped_date
FROM orders o
INNER JOIN shippers s ON o.shipper_id = s.shipper_id;

