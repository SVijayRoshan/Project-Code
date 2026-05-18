-- 04_cursors_exceptions.sql
DO $$
DECLARE
    -- Explicit cursor
    c_products CURSOR FOR
        SELECT product_name, stock_quantity
        FROM products
        WHERE stock_quantity < 100;
        
    v_product_name products.product_name%TYPE;
    v_stock_quantity products.stock_quantity%TYPE;
    
    r_customer RECORD;
BEGIN
    RAISE NOTICE '--- Products with low stock (< 100) ---';
    
    -- Open, Fetch, Close
    OPEN c_products;
    LOOP
        FETCH c_products INTO v_product_name, v_stock_quantity;
        EXIT WHEN NOT FOUND;
        
        RAISE NOTICE '% - Stock: %', v_product_name, v_stock_quantity;
        
        -- Raise custom exception if stock is extremely low
        IF v_stock_quantity < 10 THEN
            RAISE EXCEPTION 'CRITICAL: Extremely low stock detected! %', v_stock_quantity
                USING ERRCODE = 'P0001'; -- user defined exception
        END IF;
    END LOOP;
    CLOSE c_products;
    
    -- Cursor FOR loop (cleaner way)
    RAISE NOTICE '--- Using Cursor FOR Loop ---';
    FOR r_customer IN (SELECT first_name, email FROM customers) LOOP
        RAISE NOTICE '% : %', r_customer.first_name, r_customer.email;
    END LOOP;

EXCEPTION
    WHEN SQLSTATE 'P0001' THEN
        RAISE NOTICE 'Caught critical exception: %', SQLERRM;
    WHEN OTHERS THEN
        RAISE NOTICE 'Error: % - %', SQLSTATE, SQLERRM;
END;
$$;
