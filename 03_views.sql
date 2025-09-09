USE online_store_db;

-- Customer order history
CREATE OR REPLACE VIEW v_customer_history AS
SELECT c.full_name, o.order_id, o.order_date, o.status,
       SUM(oi.quantity * oi.price) AS total_amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.full_name, o.order_id, o.order_date, o.status;

-- Sales per product
CREATE OR REPLACE VIEW v_sales_per_product AS
SELECT p.name, SUM(oi.quantity) AS total_sold, SUM(oi.price*oi.quantity) AS revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.name
ORDER BY revenue DESC;
