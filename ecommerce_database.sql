-- Ecommerce database SQL script
-- Drop if exists
DROP DATABASE IF EXISTS `ecommerce`;
CREATE DATABASE `ecommerce` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `ecommerce`;

-- Customers
CREATE TABLE customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(30),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Addresses (multiple per customer)
CREATE TABLE addresses (
  address_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  label VARCHAR(50), -- e.g., Home, Office
  line1 VARCHAR(255) NOT NULL,
  line2 VARCHAR(255),
  city VARCHAR(100) NOT NULL,
  state VARCHAR(100),
  country VARCHAR(100) NOT NULL,
  postal_code VARCHAR(20),
  is_default BOOLEAN DEFAULT FALSE,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Categories
CREATE TABLE categories (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  parent_id INT DEFAULT NULL,
  FOREIGN KEY (parent_id) REFERENCES categories(category_id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Suppliers
CREATE TABLE suppliers (
  supplier_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  contact_name VARCHAR(255),
  contact_email VARCHAR(255),
  phone VARCHAR(50),
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Products
CREATE TABLE products (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  sku VARCHAR(64) NOT NULL UNIQUE,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  cost_price DECIMAL(10,2) DEFAULT 0.00,
  category_id INT,
  supplier_id INT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Inventory (stock levels per product)
CREATE TABLE inventory (
  inventory_id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 0,
  warehouse_location VARCHAR(100),
  last_checked DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Orders
CREATE TABLE orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  billing_address_id INT,
  shipping_address_id INT,
  status VARCHAR(50) NOT NULL DEFAULT 'pending',
  total_amount DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  placed_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
  FOREIGN KEY (billing_address_id) REFERENCES addresses(address_id) ON DELETE SET NULL,
  FOREIGN KEY (shipping_address_id) REFERENCES addresses(address_id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Order items
CREATE TABLE order_items (
  order_item_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  sku VARCHAR(64) NOT NULL,
  product_name VARCHAR(255) NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  line_total DECIMAL(12,2) AS (unit_price * quantity) STORED,
  FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Payments
CREATE TABLE payments (
  payment_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  payment_method VARCHAR(50), -- e.g., card, upi, netbanking
  payment_provider VARCHAR(100),
  amount DECIMAL(12,2) NOT NULL,
  currency VARCHAR(10) DEFAULT 'INR',
  status VARCHAR(50) DEFAULT 'initiated', -- succeeded, failed, refunded
  paid_at DATETIME,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Reviews / Ratings
CREATE TABLE reviews (
  review_id INT AUTO_INCREMENT PRIMARY KEY,
  product_id INT NOT NULL,
  customer_id INT NOT NULL,
  rating TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
  title VARCHAR(255),
  body TEXT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Shopping cart (persisted carts)
CREATE TABLE carts (
  cart_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE cart_items (
  cart_item_id INT AUTO_INCREMENT PRIMARY KEY,
  cart_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  added_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (cart_id) REFERENCES carts(cart_id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- Indexes for performance
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orderitems_order ON order_items(order_id);

-- Sample data
INSERT INTO customers (first_name, last_name, email, phone) VALUES
('Amit', 'Sharma', 'amit.sharma@example.com', '9876543210'),
('Priya', 'Kaur', 'priya.kaur@example.com', '9123456780'),
('Rohit', 'Verma', 'rohit.verma@example.com', '9012345678');

INSERT INTO addresses (customer_id, label, line1, city, state, country, postal_code, is_default) VALUES
(1, 'Home', '12 MG Road', 'Bengaluru', 'Karnataka', 'India', '560001', TRUE),
(2, 'Home', '45 Park Street', 'Kolkata', 'West Bengal', 'India', '700016', TRUE);

INSERT INTO categories (name, description) VALUES
('Electronics', 'Electronic items and gadgets'),
('Clothing', 'Apparel for men and women'),
('Home & Kitchen', 'Home and kitchen appliances');

INSERT INTO suppliers (name, contact_name, contact_email, phone) VALUES
('Tech Distributors Pvt Ltd', 'Sandeep Rao', 'sandeep@techdist.com', '8887776666'),
('Fashion Hub', 'Neha Singh', 'neha@fashionhub.com', '7776665555');

INSERT INTO products (sku, name, description, price, cost_price, category_id, supplier_id) VALUES
('ELEC-001', 'Wireless Headphones', 'Bluetooth over-ear headphones', 2499.00, 1500.00, 1, 1),
('ELEC-002', 'Portable Charger 10000mAh', 'Fast charging powerbank', 999.00, 500.00, 1, 1),
('CLO-001', 'Men Cotton T-Shirt', 'Comfortable cotton T-shirt, size M', 499.00, 200.00, 2, 2);

INSERT INTO inventory (product_id, quantity, warehouse_location) VALUES
(1, 120, 'WH-A1'),
(2, 300, 'WH-A1'),
(3, 80, 'WH-B2');

INSERT INTO orders (customer_id, billing_address_id, shipping_address_id, status, total_amount) VALUES
(1, 1, 1, 'processing', 2998.00),
(2, 2, 2, 'completed', 499.00);

INSERT INTO order_items (order_id, product_id, sku, product_name, unit_price, quantity) VALUES
(1, 1, 'ELEC-001', 'Wireless Headphones', 2499.00, 1),
(1, 2, 'ELEC-002', 'Portable Charger 10000mAh', 499.00, 1),
(2, 3, 'CLO-001', 'Men Cotton T-Shirt', 499.00, 1);

INSERT INTO payments (order_id, payment_method, payment_provider, amount, currency, status, paid_at) VALUES
(1, 'card', 'Razorpay', 2998.00, 'INR', 'succeeded', NOW()),
(2, 'upi', 'PhonePe', 499.00, 'INR', 'succeeded', NOW());

INSERT INTO reviews (product_id, customer_id, rating, title, body) VALUES
(1, 1, 5, 'Great sound', 'Really good battery life and sound quality.'),
(3, 2, 4, 'Comfortable', 'Good fit and fabric.');

INSERT INTO carts (customer_id) VALUES (3);
INSERT INTO cart_items (cart_id, product_id, quantity) VALUES (1, 2, 2);

-- Final notes: You can extend this script with more seed data or constraints as needed.
