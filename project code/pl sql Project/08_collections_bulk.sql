-- 08_collections_bulk.sql
-- PostgreSQL uses Arrays for collections and relies on optimized SET operations
-- instead of Oracle's FORALL/BULK COLLECT.

DO $$
DECLARE
    v_names VARCHAR[];
    v_ids INT[];
    v_prices NUMERIC[];
BEGIN
    -- Equivalent to BULK COLLECT: Using ARRAY_AGG
    SELECT ARRAY_AGG(product_name) INTO v_names FROM products;
    
    RAISE NOTICE '--- Products Collection (Array) ---';
    IF v_names IS NOT NULL THEN
        FOR i IN 1..array_length(v_names, 1) LOOP
            RAISE NOTICE 'Product %: %', i, v_names[i];
        END LOOP;
    END IF;
    
    -- Equivalent to BULK COLLECT for bulk update
    SELECT ARRAY_AGG(product_id), ARRAY_AGG(price) 
    INTO v_ids, v_prices 
    FROM products;
    
    -- In PostgreSQL, instead of FORALL, you typically use a standard UPDATE with JOIN
    -- or UPDATE from UNNEST. Here is how we update using the arrays.
    
    UPDATE products
    SET price = p.new_price
    FROM (
        SELECT unnest(v_ids) as p_id, unnest(v_prices) * 1.10 as new_price
    ) p
    WHERE products.product_id = p.p_id;
        
    -- NOTE: While we show array processing above to mirror PL/SQL collections, 
    -- the PostgreSQL idiomatic way to do this is simply:
    -- UPDATE products SET price = price * 1.10;
END;
$$;
