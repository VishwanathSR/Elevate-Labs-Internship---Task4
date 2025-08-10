-- index optimizations
-- If you often search for products by name:
CREATE INDEX idx_products_name ON products(name);

-- Query before/after index:
SELECT * 
FROM products
WHERE name = 'Petit Baguette';

-- If you frequently fetch orders for a given customer:
CREATE INDEX idx_orders_customer_id ON orders(customer_id);

-- Query before/after index:
SELECT order_id, order_date
FROM orders
WHERE customer_id = 5;

-- If you often query products and quantities together:
CREATE INDEX idx_orderitems_product_qty ON order_items(product_id, quantity);

-- Query before/after index:
SELECT product_id, SUM(quantity) AS total_sold
FROM order_items
GROUP BY product_id;
