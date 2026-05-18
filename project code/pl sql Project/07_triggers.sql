-- 07_triggers.sql

-- In PostgreSQL, triggers require a separate trigger function.

CREATE OR REPLACE FUNCTION log_product_price_change()
RETURNS TRIGGER
LANGUAGE plpgsql AS $$
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO product_price_logs (product_id, old_price, new_price, changed_by)
        VALUES (OLD.product_id, OLD.price, NEW.price, current_user);
    END IF;
    RETURN NEW;
END;
$$;

-- Drop trigger if exists
DROP TRIGGER IF EXISTS trg_product_price_audit ON products;

-- Create the trigger
CREATE TRIGGER trg_product_price_audit
AFTER UPDATE OF price ON products
FOR EACH ROW
EXECUTE FUNCTION log_product_price_change();
