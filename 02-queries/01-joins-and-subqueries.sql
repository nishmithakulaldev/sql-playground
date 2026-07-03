-- 1. All orders with user names

SELECT o.id, u.name, o.status, o.total_amount, o.created_at 
FROM public.orders o
JOIN public.users u ON o.user_id = u.id;

-- 2. All order items with product names and order info

SELECT oi.id as order_id, u.name as customer, p.name as product,
	oi.quantity, oi.unit_price
FROM public.order_items oi
JOIN public.orders o ON oi.order_id = o.id
JOIN public.products p ON oi.product_id = p.id
JOIN public.users u ON o.user_id = u.id;

-- 3. Products with their category names (include products with no category)

SELECT p.name as product, p.price, c.name as category
FROM public.products p
LEFT JOIN public.categories c ON p.category_id = c.id;

-- 4. Categories with the number of products in each

SELECT c.name as category, COUNT(p.id) AS product_count
FROM public.categories c
LEFT JOIN public.products p ON c.id = p.category_id
GROUP BY (c.name)
ORDER BY product_count desc;

-- 5. Users who have NEVER placed an order

SELECT u.name as users
FROM public.users u
LEFT JOIN public.orders o ON u.id = o.user_id
WHERE o.id IS NULL;

-- 6. Products priced above average

SELECT p.name AS product, p.price 
FROM public.products p
WHERE p.price > (SELECT AVG(price) FROM public.products);

-- 7. Users who ordered the most expensive product
--Guide provided below query:
SELECT u.name, u.email
FROM users u
WHERE u.id IN (
    SELECT o.user_id FROM orders o
    JOIN order_items oi ON o.id = oi.order_id
    WHERE oi.product_id = (
        SELECT id FROM products ORDER BY price DESC LIMIT 1
    )
);

-- Alternative solution using JOINs I wrote and which is more efficient than the above query:
SELECT DISTINCT u.name AS customer, u.email
FROM public.users u
JOIN public.orders o ON u.id = o.user_id
JOIN public.order_items oi ON o.id = oi.order_id
JOIN public.products p ON oi.product_id = p.id
WHERE p.price = (SELECT MAX(price) FROM public.products);


-- 8. For each product, show how its price compares to its category average

SELECT p.name AS product, c.name AS category, p.price,
	(SELECT AVG(p2.price)
	FROM public.products p2
	WHERE p2.category_id = p.category_id) AS category_avg
FROM public.products p
JOIN public.categories c ON p.category_id = c.id;

-- 9. Orders with more than 1 item (correlated subquery)
-- query provided in the guide:
SELECT o.id, o.total_amount,
       (SELECT COUNT(*) FROM order_items oi WHERE oi.order_id = o.id) AS item_count
FROM orders o
WHERE (SELECT COUNT(*) FROM order_items oi WHERE oi.order_id = o.id) > 1;

-- Alternative solution using JOINs which is more efficient than the above query:
SELECT o.id, o.total_amount, COUNT(oi.id) as item_count
FROM public.orders o
JOIN public.order_items oi ON o.id = oi.order_id
GROUP BY o.id
HAVING COUNT(oi.id) > 1
ORDER BY o.id asc;

-- 10. EXISTS — Users who have left at least one 5-star review

SELECT u.name
FROM users u
WHERE EXISTS (
    SELECT 1 FROM reviews r WHERE r.user_id = u.id AND r.rating = 5
);


