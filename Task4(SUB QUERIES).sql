-- SUB QUERIES
-- Get products that have been ordered at least once:
SELECT name, unit_price
FROM products
WHERE product_id IN (
    SELECT DISTINCT product_id
    FROM order_items
);

-- Get each product’s total ordered quantity:
SELECT p.name, q.total_qty
FROM (
    SELECT product_id, SUM(quantity) AS total_qty
    FROM order_items
    GROUP BY product_id
) AS q
JOIN products p ON p.product_id = q.product_id;

-- Show each customer with their total orders:
SELECT first_name, last_name,
       (SELECT COUNT(*)
        FROM orders
        WHERE customer_id = customers.customer_id) AS total_orders
FROM customers;
