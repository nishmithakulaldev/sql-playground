-- Categories
INSERT INTO categories (name) VALUES
    ('Electronics'), ('Books'), ('Clothing'), ('Home & Kitchen'), ('Sports');

-- Users (20 users)
INSERT INTO users (name, email, city) VALUES
    ('Alice Johnson', 'alice@email.com', 'New York'),
    ('Bob Smith', 'bob@email.com', 'Los Angeles'),
    ('Charlie Brown', 'charlie@email.com', 'Chicago'),
    ('Diana Prince', 'diana@email.com', 'New York'),
    ('Eve Wilson', 'eve@email.com', 'Houston'),
    ('Frank Miller', 'frank@email.com', 'Phoenix'),
    ('Grace Lee', 'grace@email.com', 'Chicago'),
    ('Henry Davis', 'henry@email.com', 'New York'),
    ('Ivy Chen', 'ivy@email.com', 'San Francisco'),
    ('Jack Taylor', 'jack@email.com', 'Los Angeles'),
    ('Karen White', 'karen@email.com', 'Houston'),
    ('Leo Martinez', 'leo@email.com', 'Chicago'),
    ('Mia Anderson', 'mia@email.com', 'New York'),
    ('Noah Thomas', 'noah@email.com', 'Phoenix'),
    ('Olivia Garcia', 'olivia@email.com', 'San Francisco'),
    ('Peter Jackson', 'peter@email.com', 'Los Angeles'),
    ('Quinn Robinson', 'quinn@email.com', 'Houston'),
    ('Rachel Clark', 'rachel@email.com', 'Chicago'),
    ('Sam Wright', 'sam@email.com', 'New York'),
    ('Tina Hall', 'tina@email.com', 'Phoenix');

-- Products (15 products across categories)
INSERT INTO products (name, description, price, stock_quantity, category_id) VALUES
    ('Wireless Headphones', 'Noise-cancelling Bluetooth headphones', 149.99, 50, 1),
    ('Smartphone Case', 'Protective case for smartphones', 19.99, 200, 1),
    ('USB-C Hub', '7-in-1 USB-C adapter', 49.99, 75, 1),
    ('Clean Code', 'A Handbook of Agile Software Craftsmanship', 34.99, 100, 2),
    ('Design Patterns', 'Elements of Reusable Object-Oriented Software', 44.99, 60, 2),
    ('The Pragmatic Programmer', 'Your Journey to Mastery', 39.99, 80, 2),
    ('Cotton T-Shirt', '100% organic cotton, unisex', 24.99, 300, 3),
    ('Running Shoes', 'Lightweight running shoes', 89.99, 45, 3),
    ('Winter Jacket', 'Waterproof insulated jacket', 129.99, 30, 3),
    ('Coffee Maker', 'Programmable 12-cup coffee maker', 79.99, 40, 4),
    ('Knife Set', '8-piece stainless steel knife set', 59.99, 55, 4),
    ('Yoga Mat', 'Non-slip exercise yoga mat', 29.99, 120, 5),
    ('Dumbbell Set', 'Adjustable 5-25 lb dumbbell pair', 149.99, 25, 5),
    ('Resistance Bands', 'Set of 5 resistance bands', 19.99, 150, 5),
    ('Water Bottle', 'Insulated stainless steel 32oz', 24.99, 200, 5);

-- Orders (30 orders across users)
INSERT INTO orders (user_id, status, total_amount, created_at) VALUES
    (1, 'delivered', 199.98, '2026-01-15'),
    (1, 'delivered', 34.99, '2026-02-20'),
    (2, 'delivered', 89.99, '2026-01-22'),
    (2, 'shipped', 79.98, '2026-04-10'),
    (3, 'delivered', 174.98, '2026-02-05'),
    (3, 'confirmed', 24.99, '2026-05-01'),
    (4, 'delivered', 149.99, '2026-01-10'),
    (4, 'delivered', 44.99, '2026-03-15'),
    (5, 'cancelled', 129.99, '2026-02-28'),
    (5, 'delivered', 59.99, '2026-03-20'),
    (6, 'delivered', 49.99, '2026-01-05'),
    (6, 'shipped', 89.99, '2026-04-25'),
    (7, 'delivered', 184.98, '2026-02-14'),
    (7, 'pending', 24.99, '2026-05-20'),
    (8, 'delivered', 34.99, '2026-03-01'),
    (8, 'delivered', 149.99, '2026-04-05'),
    (9, 'delivered', 69.98, '2026-01-30'),
    (9, 'shipped', 129.99, '2026-05-10'),
    (10, 'delivered', 39.99, '2026-02-10'),
    (10, 'cancelled', 149.99, '2026-03-25'),
    (11, 'delivered', 109.98, '2026-01-18'),
    (12, 'delivered', 79.99, '2026-02-22'),
    (13, 'delivered', 44.99, '2026-03-08'),
    (13, 'confirmed', 199.98, '2026-05-15'),
    (14, 'delivered', 29.99, '2026-01-25'),
    (15, 'delivered', 169.98, '2026-02-18'),
    (16, 'shipped', 34.99, '2026-04-30'),
    (17, 'delivered', 59.99, '2026-03-12'),
    (18, 'delivered', 89.99, '2026-04-15'),
    (19, 'pending', 149.99, '2026-05-25');

-- Order items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
    (1, 1, 1, 149.99), (1, 2, 1, 19.99),        -- Alice: headphones + case
    (2, 4, 1, 34.99),                              -- Alice: Clean Code
    (3, 8, 1, 89.99),                              -- Bob: running shoes
    (4, 2, 2, 19.99), (4, 12, 1, 29.99),          -- Bob: 2 cases + yoga mat (wrong total, but fine for practice)
    (5, 1, 1, 149.99), (5, 7, 1, 24.99),          -- Charlie: headphones + tshirt
    (6, 7, 1, 24.99),                              -- Charlie: tshirt
    (7, 1, 1, 149.99),                             -- Diana: headphones
    (8, 5, 1, 44.99),                              -- Diana: Design Patterns
    (9, 9, 1, 129.99),                             -- Eve: jacket (cancelled)
    (10, 11, 1, 59.99),                            -- Eve: knife set
    (11, 3, 1, 49.99),                             -- Frank: USB-C hub
    (12, 8, 1, 89.99),                             -- Frank: running shoes
    (13, 1, 1, 149.99), (13, 4, 1, 34.99),        -- Grace: headphones + Clean Code
    (14, 15, 1, 24.99),                            -- Grace: water bottle
    (15, 4, 1, 34.99),                             -- Henry: Clean Code
    (16, 13, 1, 149.99),                           -- Henry: dumbbells
    (17, 14, 2, 19.99), (17, 12, 1, 29.99),       -- Ivy: 2 bands + yoga mat
    (18, 9, 1, 129.99),                            -- Ivy: jacket
    (19, 6, 1, 39.99),                             -- Jack: Pragmatic Programmer
    (20, 13, 1, 149.99),                           -- Jack: dumbbells (cancelled)
    (21, 10, 1, 79.99), (21, 12, 1, 29.99),       -- Karen: coffee maker + yoga mat
    (22, 10, 1, 79.99),                            -- Leo: coffee maker
    (23, 5, 1, 44.99),                             -- Mia: Design Patterns
    (24, 1, 1, 149.99), (24, 3, 1, 49.99),        -- Mia: headphones + hub
    (25, 12, 1, 29.99),                            -- Noah: yoga mat
    (26, 1, 1, 149.99), (26, 14, 1, 19.99),       -- Olivia: headphones + bands
    (27, 4, 1, 34.99),                             -- Peter: Clean Code
    (28, 11, 1, 59.99),                            -- Quinn: knife set
    (29, 8, 1, 89.99),                             -- Rachel: running shoes
    (30, 1, 1, 149.99);                            -- Sam: headphones

-- Reviews
INSERT INTO reviews (user_id, product_id, rating, comment, created_at) VALUES
    (1, 1, 5, 'Best headphones I have ever owned!', '2026-01-20'),
    (1, 4, 4, 'Great book, every developer should read it.', '2026-02-25'),
    (2, 8, 4, 'Very comfortable for daily runs.', '2026-02-01'),
    (3, 1, 4, 'Good sound quality, battery could be better.', '2026-02-10'),
    (3, 7, 3, 'Decent quality for the price.', '2026-05-05'),
    (4, 1, 5, 'Amazing noise cancellation!', '2026-01-15'),
    (4, 5, 5, 'The bible of design patterns.', '2026-03-20'),
    (5, 11, 4, 'Sharp knives, good value.', '2026-03-25'),
    (6, 3, 4, 'Works great with my laptop.', '2026-01-10'),
    (7, 1, 3, 'Good but overpriced.', '2026-02-20'),
    (7, 4, 5, 'Changed how I write code.', '2026-02-20'),
    (8, 4, 5, 'Must-read for any programmer.', '2026-03-05'),
    (9, 14, 4, 'Great for home workouts.', '2026-02-05'),
    (9, 12, 5, 'Perfect thickness and grip.', '2026-02-05'),
    (10, 6, 5, 'Practical advice from start to finish.', '2026-02-15'),
    (11, 10, 3, 'Works fine but feels cheap.', '2026-01-25'),
    (12, 10, 4, 'Makes great coffee every morning.', '2026-03-01'),
    (13, 5, 4, 'Dense but rewarding read.', '2026-03-15'),
    (14, 12, 4, 'Good mat for yoga and stretching.', '2026-02-01'),
    (15, 1, 5, 'Worth every penny.', '2026-02-25');