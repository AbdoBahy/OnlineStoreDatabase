USE online_store_db;

-- Show all customers
SELECT * FROM customers;

-- Customer order history
SELECT * FROM v_customer_history;

-- Sales analysis per product
SELECT * FROM v_sales_per_product;

-- Place new order (Sara buys 2 headphones)
CALL sp_place_order(2,2,2);

-- Track order with ID=1
CALL sp_track_order(1);
