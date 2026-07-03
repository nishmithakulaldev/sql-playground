-- 21. Check query performance WITHOUT index
EXPLAIN ANALYZE
SELECT * FROM orders WHERE user_id = 1;

-- 22. Create an index
CREATE INDEX idx_orders_user_id ON orders(user_id);

-- 23. Check performance WITH index (run query 21 again)
EXPLAIN ANALYZE
SELECT * FROM orders WHERE user_id = 1;

-- Compare the execution times! The index version should be faster.

-- 24. Composite index — for queries that filter on multiple columns
CREATE INDEX idx_orders_status_created ON orders(status, created_at);

EXPLAIN ANALYZE
SELECT * FROM orders WHERE status = 'delivered' AND created_at > '2026-03-01';

-- 25. Index on foreign keys (best practice)
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_reviews_product_id ON reviews(product_id);
CREATE INDEX idx_reviews_user_id ON reviews(user_id);
CREATE INDEX idx_products_category_id ON products(category_id);