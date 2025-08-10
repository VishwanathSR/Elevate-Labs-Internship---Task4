-- INNER JOIN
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

-- LEFT JOIN
-- Get all customers and their orders (if any)
SELECT c.customer_id, c.first_name, o.order_id, o.order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- Get all products and their order quantities (if any)
SELECT p.product_id, p.name, oi.quantity
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id;

-- Get orders with shipper info (even if not shipped)
SELECT o.order_id, o.order_date, s.name AS shipper_name
FROM orders o
LEFT JOIN shippers s ON o.shipper_id = s.shipper_id;

-- RIGHT JOIN
-- Get all orders and their customers (even if some customers have no matching orders in the table — unlikely here but for demo)
SELECT o.order_id, c.first_name, c.last_name
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id;

-- Get all order items with product names (showing all products, even if not ordered)
SELECT oi.order_id, p.name, oi.quantity
FROM order_items oi
RIGHT JOIN products p ON oi.product_id = p.product_id;

-- Get shippers and the orders they shipped
SELECT o.order_id, s.name AS shipper_name
FROM orders o
RIGHT JOIN shippers s ON o.shipper_id = s.shipper_id;

