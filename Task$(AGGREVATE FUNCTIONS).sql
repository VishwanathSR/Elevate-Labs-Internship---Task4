-- Get products priced above the average price of all products:
SELECT name, unit_price
FROM products
WHERE unit_price > (
    SELECT AVG(unit_price)
    FROM products
);

-- Get total quantity ordered for each product:
SELECT p.name, q.total_qty
FROM (
    SELECT product_id, SUM(quantity) AS total_qty
    FROM order_items
    GROUP BY product_id
) AS q
JOIN products p ON p.product_id = q.product_id;

-- Show each customer with their total amount spent:
SELECT first_name, last_name,
       (SELECT SUM(quantity * unit_price)
        FROM order_items oi
        JOIN orders o ON oi.order_id = o.order_id
        WHERE o.customer_id = customers.customer_id) AS total_spent
FROM customers;
