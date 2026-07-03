 -- 26. Basic transaction — Transfer "stock" between concepts
BEGIN;
    UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 1;
    UPDATE products SET stock_quantity = stock_quantity + 1 WHERE id = 2;
COMMIT;

-- 27. Transaction with rollback — Simulate a failure
BEGIN;
    UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 1;
    -- Oops, something went wrong!
    ROLLBACK;
    -- Neither update is applied. This is Atomicity — all or nothing.

-- 28. Real scenario — Place an order (multiple tables must be consistent)
BEGIN;
    -- Insert order
    INSERT INTO orders (user_id, status, total_amount)
    VALUES (1, 'pending', 149.99)
    RETURNING id;
    -- Suppose this returns id = 31

    -- Insert order item
    INSERT INTO order_items (order_id, product_id, quantity, unit_price)
    VALUES (31, 1, 1, 149.99);

    -- Decrease stock
    UPDATE products SET stock_quantity = stock_quantity - 1 WHERE id = 1;

COMMIT;