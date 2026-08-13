-- E-Commerce Sales Analytics Seed Data
-- Dialect: MySQL

USE ecommerce_analytics;

-- Disable constraints temporarily to safely load data
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE order_items;
TRUNCATE TABLE orders;
TRUNCATE TABLE products;
TRUNCATE TABLE categories;
TRUNCATE TABLE customers;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Insert Categories
INSERT INTO categories (category_id, category_name, description) VALUES
(1, 'Electronics', 'Gadgets, devices, and computer accessories'),
(2, 'Apparel', 'Clothing, footwear, and accessories'),
(3, 'Home & Kitchen', 'Furniture, appliances, and kitchen tools'),
(4, 'Books', 'Physical and electronic books across genres'),
(5, 'Sports & Outdoors', 'Athletic gear, outdoor equipment, and fitness accessories');

-- 2. Insert Customers
INSERT INTO customers (customer_id, first_name, last_name, email, phone, city, state, country, created_at) VALUES
(1, 'John', 'Doe', 'john.doe@example.com', '555-0100', 'New York', 'NY', 'USA', '2026-01-10 10:00:00'),
(2, 'Jane', 'Smith', 'jane.smith@example.com', '555-0101', 'Los Angeles', 'CA', 'USA', '2026-01-15 14:30:00'),
(3, 'Alice', 'Johnson', 'alice.j@example.com', '555-0102', 'Chicago', 'IL', 'USA', '2026-02-01 09:15:00'),
(4, 'Bob', 'Brown', 'bob.brown@example.com', '555-0103', 'Houston', 'TX', 'USA', '2026-02-12 18:20:00'),
(5, 'Charlie', 'Davis', 'charlie.d@example.com', '555-0104', 'Miami', 'FL', 'USA', '2026-03-05 11:45:00'),
(6, 'Emily', 'Wilson', 'emily.w@example.com', '555-0105', 'Seattle', 'WA', 'USA', '2026-03-18 16:10:00'),
(7, 'David', 'Martinez', 'david.m@example.com', '555-0106', 'Austin', 'TX', 'USA', '2026-04-02 08:30:00'),
(8, 'Sophia', 'Taylor', 'sophia.t@example.com', '555-0107', 'San Francisco', 'CA', 'USA', '2026-04-20 13:00:00');

-- 3. Insert Products
INSERT INTO products (product_id, product_name, category_id, price, stock_quantity, created_at) VALUES
(1, 'Smartphone X', 1, 699.99, 50, '2026-01-01 00:00:00'),
(2, 'Wireless Headphones', 1, 149.99, 120, '2026-01-01 00:00:00'),
(3, 'Running Shoes', 2, 89.99, 200, '2026-01-01 00:00:00'),
(4, 'Leather Jacket', 2, 199.99, 40, '2026-01-01 00:00:00'),
(5, 'Blender Pro', 3, 79.99, 75, '2026-01-01 00:00:00'),
(6, 'Coffee Maker', 3, 119.99, 60, '2026-01-01 00:00:00'),
(7, 'Database Systems Book', 4, 59.99, 150, '2026-01-01 00:00:00'),
(8, 'SQL Cookbook', 4, 39.99, 300, '2026-01-01 00:00:00'),
(9, 'Yoga Mat', 5, 24.99, 180, '2026-01-01 00:00:00'),
(10, 'Camping Tent 4-Person', 5, 159.99, 25, '2026-01-01 00:00:00');

-- 4. Insert Orders (Spread out over Q1 & Q2 2026 to facilitate trend analysis)
INSERT INTO orders (order_id, customer_id, order_date, status, shipping_city, shipping_state) VALUES
-- January 2026 Orders
(1, 1, '2026-01-12 11:30:00', 'Delivered', 'New York', 'NY'),
(2, 2, '2026-01-20 15:45:00', 'Delivered', 'Los Angeles', 'CA'),
-- February 2026 Orders
(3, 3, '2026-02-05 10:15:00', 'Delivered', 'Chicago', 'IL'),
(4, 1, '2026-02-15 14:00:00', 'Delivered', 'New York', 'NY'), -- Repeat Customer
(5, 4, '2026-02-22 09:30:00', 'Delivered', 'Houston', 'TX'),
-- March 2026 Orders
(6, 5, '2026-03-10 16:20:00', 'Delivered', 'Miami', 'FL'),
(7, 2, '2026-03-15 11:00:00', 'Delivered', 'Los Angeles', 'CA'), -- Repeat Customer
(8, 6, '2026-03-25 13:45:00', 'Delivered', 'Seattle', 'WA'),
-- April 2026 Orders
(9, 7, '2026-04-05 14:10:00', 'Delivered', 'Austin', 'TX'),
(10, 3, '2026-04-12 10:00:00', 'Delivered', 'Chicago', 'IL'), -- Repeat Customer
(11, 8, '2026-04-25 17:30:00', 'Delivered', 'San Francisco', 'CA'),
-- May 2026 Orders
(12, 4, '2026-05-02 11:15:00', 'Shipped', 'Houston', 'TX'), -- Repeat Customer
(13, 5, '2026-05-18 15:00:00', 'Pending', 'Miami', 'FL'), -- Repeat Customer
(14, 1, '2026-05-29 16:45:00', 'Delivered', 'New York', 'NY'); -- Repeat Customer

-- 5. Insert Order Items (quantities and prices corresponding to products)
INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price) VALUES
-- Order 1: 1 Smartphone, 1 Headphones
(1, 1, 1, 1, 699.99),
(2, 1, 2, 1, 149.99),
-- Order 2: 1 Running Shoes, 1 Yoga Mat
(3, 2, 3, 1, 89.99),
(4, 2, 9, 2, 24.99),
-- Order 3: 1 Blender Pro, 1 SQL Cookbook
(5, 3, 5, 1, 79.99),
(6, 3, 8, 1, 39.99),
-- Order 4: 1 Leather Jacket
(7, 4, 4, 1, 199.99),
-- Order 5: 1 Database Systems Book, 1 SQL Cookbook
(8, 5, 7, 1, 59.99),
(9, 5, 8, 2, 39.99),
-- Order 6: 1 Coffee Maker, 1 Yoga Mat
(10, 6, 6, 1, 119.99),
(11, 6, 9, 1, 24.99),
-- Order 7: 1 Smartphone X
(12, 7, 1, 1, 699.99),
-- Order 8: 1 Camping Tent, 1 Running Shoes
(13, 8, 10, 1, 159.99),
(14, 8, 3, 1, 89.99),
-- Order 9: 1 Leather Jacket, 1 Coffee Maker
(15, 9, 4, 1, 199.99),
(16, 9, 6, 1, 119.99),
-- Order 10: 1 Database Systems Book
(17, 10, 7, 1, 59.99),
-- Order 11: 1 Smartphone, 1 Wireless Headphones
(18, 11, 1, 1, 699.99),
(19, 11, 2, 1, 149.99),
-- Order 12: 2 SQL Cookbooks
(20, 12, 8, 2, 39.99),
-- Order 13: 1 Blender Pro
(21, 13, 5, 1, 79.99),
-- Order 14: 1 Wireless Headphones, 1 Yoga Mat
(22, 14, 2, 1, 149.99),
(23, 14, 9, 1, 24.99);
