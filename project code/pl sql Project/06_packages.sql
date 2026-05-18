-- 06_packages.sql
-- Note: PostgreSQL does NOT support Oracle-style Packages.
-- To emulate them, we typically group functions/procedures into a schema
-- or use a naming convention. Here we use a naming convention: pkg_order_mgmt_*

CREATE OR REPLACE PROCEDURE pkg_order_mgmt_cancel_order(p_order_id INT)
LANGUAGE plpgsql AS $$
DECLARE
    v_status orders.status%TYPE;
    r_item RECORD;
BEGIN
    SELECT status INTO STRICT v_status FROM orders WHERE order_id = p_order_id;
    
    IF v_status = 'SHIPPED' THEN
        RAISE EXCEPTION 'Cannot cancel a shipped order.';
    END IF;
    
    UPDATE orders SET status = 'CANCELLED' WHERE order_id = p_order_id;
    
    -- Restore stock
    FOR r_item IN (SELECT product_id, quantity FROM order_items WHERE order_id = p_order_id) LOOP
        UPDATE products
        SET stock_quantity = stock_quantity + r_item.quantity
        WHERE product_id = r_item.product_id;
    END LOOP;
    
    COMMIT;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE EXCEPTION 'Order not found.';
END;
$$;

CREATE OR REPLACE FUNCTION pkg_order_mgmt_get_order_status(p_order_id INT) 
RETURNS VARCHAR
LANGUAGE plpgsql AS $$
DECLARE
    v_status orders.status%TYPE;
BEGIN
    SELECT status INTO STRICT v_status FROM orders WHERE order_id = p_order_id;
    RETURN v_status;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'NOT FOUND';
END;
$$;
