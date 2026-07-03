--- JSONB
-- 29. Add a metadata JSONB column to products
ALTER TABLE products ADD COLUMN metadata JSONB DEFAULT '{}';

-- Update some products with metadata
UPDATE products SET metadata = '{"color": "black", "wireless": true, "battery_hours": 30}'
WHERE id = 1;
UPDATE products SET metadata = '{"color": "silver", "ports": 7}'
WHERE id = 3;
UPDATE products SET metadata = '{"pages": 464, "publisher": "Prentice Hall"}'
WHERE id = 4;

-- Query JSONB fields
SELECT name, metadata->>'color' AS color
FROM products
WHERE metadata->>'color' IS NOT NULL;

-- Filter by JSONB value
SELECT name, metadata
FROM products
WHERE metadata @> '{"wireless": true}';

---- Array Type

-- 30. Add tags array to products
ALTER TABLE products ADD COLUMN tags TEXT[] DEFAULT '{}';

UPDATE products SET tags = ARRAY['electronics', 'audio', 'wireless'] WHERE id = 1;
UPDATE products SET tags = ARRAY['electronics', 'accessories'] WHERE id = 2;
UPDATE products SET tags = ARRAY['book', 'programming', 'bestseller'] WHERE id = 4;

-- Query arrays
SELECT name, tags FROM products WHERE 'wireless' = ANY(tags);
SELECT name, tags FROM products WHERE tags @> ARRAY['electronics'];



---- Useful PostgreSQL Functions

-- 31. STRING_AGG — Concatenate values (like C# string.Join)
SELECT c.name AS category,
       STRING_AGG(p.name, ', ' ORDER BY p.price DESC) AS products
FROM categories c
JOIN products p ON c.id = p.category_id
GROUP BY c.name;

-- 32. COALESCE — Default value for NULL (like C# ??)
SELECT
    p.name,
    COALESCE(AVG(r.rating), 0) AS avg_rating,
    COALESCE(COUNT(r.id), 0) AS review_count
FROM products p
LEFT JOIN reviews r ON p.id = r.product_id
GROUP BY p.id, p.name;

-- 33. DATE functions
SELECT
    DATE_TRUNC('month', created_at) AS month,
    COUNT(*) AS orders,
    TO_CHAR(DATE_TRUNC('month', created_at), 'Month YYYY') AS month_name
FROM orders
GROUP BY DATE_TRUNC('month', created_at)
ORDER BY month;

-- 34. CASE expressions — Categorize data
SELECT
    name,
    price,
    CASE
        WHEN price >= 100 THEN 'Premium'
        WHEN price >= 50 THEN 'Mid-range'
        ELSE 'Budget'
    END AS price_tier,
    CASE
        WHEN stock_quantity = 0 THEN 'Out of Stock'
        WHEN stock_quantity < 30 THEN 'Low Stock'
        ELSE 'In Stock'
    END AS availability
FROM products;

-- 35. UPSERT (INSERT ON CONFLICT) — Insert or update
INSERT INTO reviews (user_id, product_id, rating, comment)
VALUES (1, 1, 4, 'Updated: Still great but found a minor issue')
ON CONFLICT (user_id, product_id)
DO UPDATE SET rating = EXCLUDED.rating, comment = EXCLUDED.comment;


--- Challenge Queries

-- 36. Find products that have been ordered but never reviewed
SELECT p.name
FROM products p
JOIN order_items oi ON p.id = oi.product_id
LEFT JOIN reviews r ON p.id = r.product_id
WHERE r.id IS NULL
GROUP BY p.id, p.name;

-- 37. Find each user's favorite category (where they spent the most)
WITH user_category_spending AS (
    SELECT
        u.name AS user_name,
        c.name AS category,
        SUM(oi.quantity * oi.unit_price) AS spent,
        ROW_NUMBER() OVER (PARTITION BY u.id ORDER BY SUM(oi.quantity * oi.unit_price) DESC) AS rn
    FROM users u
    JOIN orders o ON u.id = o.user_id
    JOIN order_items oi ON o.id = oi.order_id
    JOIN products p ON oi.product_id = p.id
    JOIN categories c ON p.category_id = c.id
    WHERE o.status != 'cancelled'
    GROUP BY u.id, u.name, c.id, c.name
)
SELECT user_name, category, spent
FROM user_category_spending
WHERE rn = 1;

-- 38. Month-over-month revenue growth rate
WITH monthly AS (
    SELECT
        DATE_TRUNC('month', created_at) AS month,
        SUM(total_amount) AS revenue
    FROM orders
    WHERE status != 'cancelled'
    GROUP BY DATE_TRUNC('month', created_at)
)
SELECT
    TO_CHAR(month, 'YYYY-MM') AS month,
    revenue,
    LAG(revenue) OVER (ORDER BY month) AS prev_month,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month)) * 100.0 /
        NULLIF(LAG(revenue) OVER (ORDER BY month), 0),
        2
    ) AS growth_rate_pct
FROM monthly
ORDER BY month;