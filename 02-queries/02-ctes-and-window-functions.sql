-- 11. CTE — Monthly revenue (readable alternative to nested subqueries)
WITH monthly_revenue AS (
	SELECT 
		DATE_TRUNC('month', o.created_at) AS month,
		SUM(o.total_amount) AS revenue
	FROM public.orders o
	WHERE o.status != 'cancelled'
	GROUP BY DATE_TRUNC('month', o.created_at)
)

SELECT
	TO_CHAR(month, 'YYYY-MM') as month,
	revenue,
	SUM(revenue) OVER (ORDER BY month) AS running_total
FROM monthly_revenue
ORDER BY month;

-- 12. CTE — Customer lifetime value (total spent per customer)

WITH customer_spending AS (
	SELECT u.id, u.name,
		COUNT(o.id) AS order_count,
		COALESCE(SUM(o.total_amount), 0) AS total_spent
	FROM public.users u
	LEFT JOIN public.orders o ON u.id = o.user_id AND o.status != 'cancelled'
	GROUP BY u.id, u.name
)

SELECT 
	name,
	order_count,
	total_spent,
	CASE
		WHEN total_spent >= 200 THEN 'Gold'
		WHEN total_spent >= 100 THEN 'Silver'
		ELSE 'Bronze'
	END AS tier
FROM customer_spending
ORDER BY total_spent DESC

-- 13. Multiple CTEs — Products with revenue and review stats

WITH product_revenue AS (
    SELECT
        oi.product_id,
        SUM(oi.quantity * oi.unit_price) AS total_revenue,
        SUM(oi.quantity) AS units_sold
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.id
    WHERE o.status != 'cancelled'
    GROUP BY oi.product_id
),
product_reviews AS (
    SELECT
        product_id,
        COUNT(*) AS review_count,
        ROUND(AVG(rating), 2) AS avg_rating
    FROM reviews
    GROUP BY product_id
)
SELECT
    p.name,
    COALESCE(pr.total_revenue, 0) AS revenue,
    COALESCE(pr.units_sold, 0) AS units_sold,
    COALESCE(rv.review_count, 0) AS reviews,
    COALESCE(rv.avg_rating, 0) AS avg_rating
FROM products p
LEFT JOIN product_revenue pr ON p.id = pr.product_id
LEFT JOIN product_reviews rv ON p.id = rv.product_id
ORDER BY revenue DESC;


-- 14. ROW_NUMBER — Rank products by price within each category
SELECT
    c.name AS category,
    p.name AS product,
    p.price,
    ROW_NUMBER() OVER (PARTITION BY c.id ORDER BY p.price DESC) AS price_rank
FROM products p
JOIN categories c ON p.category_id = c.id;

-- ApproachTied rows getNext row gets:
-- ROW_NUMBER() => 1, 2 (arbitrary order),3
-- RANK() => 1, 1, 3 (gap)
-- DENSE_RANK() => 1, 1, 2 (no gap)


-- 15. RANK vs DENSE_RANK — Rank users by total spending
SELECT
    u.name,
    SUM(o.total_amount) AS total_spent,
    RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS rank,
    DENSE_RANK() OVER (ORDER BY SUM(o.total_amount) DESC) AS dense_rank
FROM users u
JOIN orders o ON u.id = o.user_id
WHERE o.status != 'cancelled'
GROUP BY u.id, u.name;

-- 16. LAG / LEAD — Show each order with the previous order's date
SELECT
    u.name,
    o.id AS order_id,
    o.created_at,
    LAG(o.created_at) OVER (PARTITION BY u.id ORDER BY o.created_at) AS previous_order,
    o.created_at - LAG(o.created_at) OVER (PARTITION BY u.id ORDER BY o.created_at) AS days_between
FROM orders o
JOIN users u ON o.user_id = u.id
WHERE o.status != 'cancelled'
ORDER BY u.name, o.created_at;


-- 17. Running total — Cumulative revenue per user
SELECT
    u.name,
    o.created_at,
    o.total_amount,
    SUM(o.total_amount) OVER (
        PARTITION BY u.id
        ORDER BY o.created_at
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_spent
FROM orders o
JOIN users u ON o.user_id = u.id
WHERE o.status != 'cancelled'
ORDER BY u.name, o.created_at;

-- 18. NTILE — Divide products into price quartiles
SELECT
    name,
    price,
    NTILE(4) OVER (ORDER BY price) AS price_quartile
FROM products;

-- 19. Percentage of total — Each product's revenue as % of total revenue
SELECT
    p.name,
    SUM(oi.quantity * oi.unit_price) AS product_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100.0 /
        SUM(SUM(oi.quantity * oi.unit_price)) OVER (),
        2
    ) AS revenue_percentage
FROM order_items oi
JOIN products p ON oi.product_id = p.id
JOIN orders o ON oi.order_id = o.id
WHERE o.status != 'cancelled'
GROUP BY p.id, p.name
ORDER BY product_revenue DESC;

-- 20. Top N per group — Top 2 most expensive products per category
SELECT category, product, price
FROM (
    SELECT
        c.name AS category,
        p.name AS product,
        p.price,
        ROW_NUMBER() OVER (PARTITION BY c.id ORDER BY p.price DESC) AS rn
    FROM products p
    JOIN categories c ON p.category_id = c.id
) ranked
WHERE rn <= 2;