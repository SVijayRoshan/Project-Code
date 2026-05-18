-- 03_anonymous_blocks.sql
-- Basic block demonstrating variables, %TYPE, conditions, and loops in PL/pgSQL
DO $$
DECLARE
    v_customer_id customers.customer_id%TYPE := 1;
    v_first_name customers.first_name%TYPE;
    v_last_name customers.last_name%TYPE;
    v_counter INT := 1;
BEGIN
    -- Select data into variables
    SELECT first_name, last_name 
    INTO STRICT v_first_name, v_last_name
    FROM customers
    WHERE customer_id = v_customer_id;
    
    RAISE NOTICE 'Customer Info: % %', v_first_name, v_last_name;
    
    -- Conditional IF statement
    IF length(v_first_name) > 3 THEN
        RAISE NOTICE 'First name has more than 3 characters.';
    ELSE
        RAISE NOTICE 'First name is short.';
    END IF;

    -- Basic Loop
    RAISE NOTICE 'Counting using basic loop:';
    LOOP
        RAISE NOTICE 'Counter: %', v_counter;
        v_counter := v_counter + 1;
        EXIT WHEN v_counter > 3;
    END LOOP;
    
    -- FOR Loop
    RAISE NOTICE 'Counting using FOR loop:';
    FOR i IN 1..3 LOOP
        RAISE NOTICE 'FOR Loop iteration: %', i;
    END LOOP;
    
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE NOTICE 'No customer found with ID: %', v_customer_id;
    WHEN OTHERS THEN
        RAISE NOTICE 'An unexpected error occurred: %', SQLERRM;
END;
$$;
