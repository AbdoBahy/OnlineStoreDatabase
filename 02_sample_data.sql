USE online_store_db;

-- Customers
INSERT INTO customers (full_name, email, phone, address) VALUES
('Ahmed Ali','ahmed.ali@example.com','+201000111222','Cairo, Egypt'),
('Sara Mohamed','sara.m@example.com','+201000333444','Alexandria, Egypt'),
('John Smith','john.smith@example.com','+201000555666','London, UK');

-- Products
INSERT INTO products (name, category, price, stock) VALUES
('Laptop', 'Electronics', 12000.00, 10),
('Headphones', 'Electronics', 800.00, 30),
('Smartphone', 'Electronics', 9000.00, 15),
('T-Shirt', 'Clothing', 250.00, 50),
('Sneakers', 'Footwear', 1200.00, 20);

-- Orders
INSERT INTO orders (customer_id, status) VALUES
(1,'Delivered'),
(2,'Pending'),
(3,'Shipped');

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1,1,1,12000.00),
(1,2,2,1600.00),
(2,4,3,750.00),
(3,3,1,9000.00),
(3,5,1,1200.00);

-- Payments
INSERT INTO payments (order_id, amount, method) VALUES
(1,13600.00,'Credit Card'),
(3,10200.00,'PayPal');
