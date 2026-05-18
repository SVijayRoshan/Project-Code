-- 05_procedures_functions.sql

-- Create a Procedure
CREATE OR REPLACE PROCEDURE create_order (
    p_customer_id INT,
    p_product_id INT,
    p_quantity INT,
    INOUT o_order_id INT DEFAULT NULL
)
LANGUAGE plpgsql AS $$
DECLARE
    v_price products.price%TYPE;
    v_stock products.stock_quantity%TYPE;
BEGIN
    -- Check product stock and price
    SELECT price, stock_quantity INTO STRICT v_price, v_stock
    FROM products
    WHERE product_id = p_product_id;
    
    IF v_stock < p_quantity THEN
        RAISE EXCEPTION 'Insufficient stock available.';
    END IF;

    -- Insert Order
    INSERT INTO orders (customer_id, order_date, status, total_amount)
    VALUES (p_customer_id, CURRENT_TIMESTAMP, 'PENDING', p_quantity * v_price)
    RETURNING order_id INTO o_order_id;
    
    -- Insert Order Item
    INSERT INTO order_items (order_id, product_id, quantity, unit_price)
    VALUES (o_order_id, p_product_id, p_quantity, v_price);
    
    -- Deduct Stock
    UPDATE products
    SET stock_quantity = stock_quantity - p_quantity
    WHERE product_id = p_product_id;
    
    COMMIT; -- PostgreSQL 11+ procedures support COMMIT inside the procedure
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE EXCEPTION 'Product not found.';
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
$$;

-- Create a Function
CREATE OR REPLACE FUNCTION get_total_customer_spend (
    p_customer_id INT
) RETURNS NUMERIC
LANGUAGE plpgsql AS $$
DECLARE
    v_total NUMERIC := 0;
BEGIN
    SELECT COALESCE(SUM(total_amount), 0) INTO v_total
    FROM orders
    WHERE customer_id = p_customer_id;
    
    RETURN v_total;
EXCEPTION
    WHEN OTHERS THEN
        RETURN -1;
END;
$$;
