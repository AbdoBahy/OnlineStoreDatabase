USE online_store_db;
DELIMITER $$

-- Place an order
CREATE PROCEDURE sp_place_order(IN p_customer_id INT, IN p_product_id INT, IN p_qty INT)
BEGIN
  DECLARE product_price DECIMAL(10,2);
  DECLARE current_stock INT;

  SELECT price, stock INTO product_price, current_stock FROM products WHERE product_id = p_product_id;

  IF current_stock < p_qty THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Not enough stock!';
  ELSE
    -- Create new order
    INSERT INTO orders (customer_id, status) VALUES (p_customer_id, 'Pending');
    SET @new_order_id = LAST_INSERT_ID();

    -- Add item
    INSERT INTO order_items (order_id, product_id, quantity, price)
    VALUES (@new_order_id, p_product_id, p_qty, product_price);

    -- Reduce stock
    UPDATE products SET stock = stock - p_qty WHERE product_id = p_product_id;
  END IF;
END$$

-- Track order
CREATE PROCEDURE sp_track_order(IN p_order_id INT)
BEGIN
  SELECT o.order_id, o.status, o.order_date, c.full_name, SUM(oi.quantity*oi.price) AS total_amount
  FROM orders o
  JOIN customers c ON o.customer_id = c.customer_id
  JOIN order_items oi ON o.order_id = oi.order_id
  WHERE o.order_id = p_order_id
  GROUP BY o.order_id, o.status, o.order_date, c.full_name;
END$$

DELIMITER ;
