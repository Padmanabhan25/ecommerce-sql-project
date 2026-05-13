-- ============================================================
--  E-COMMERCE SQL PORTFOLIO PROJECT  (MySQL compatible)
--  Tested on MySQL 8.0+
-- ============================================================


-- ============================================================
--  SECTION 1 : SCHEMA & SAMPLE DATA
-- ============================================================

-- Drop tables in reverse FK order
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

-- 1. customers
CREATE TABLE customers (
    customer_id   INT AUTO_INCREMENT PRIMARY KEY,
    first_name    VARCHAR(50),
    last_name     VARCHAR(50),
    email         VARCHAR(100) UNIQUE,
    city          VARCHAR(50),
    signup_date   DATE
);

-- 2. categories  (no FK — define it first)
CREATE TABLE categories (
    category_id   INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50)
);

-- 3. products  (FK to categories — both INT, now compatible)
CREATE TABLE products (
    product_id    INT AUTO_INCREMENT PRIMARY KEY,
    product_name  VARCHAR(100),
    category_id   INT,
    price         DECIMAL(10, 2),
    stock_qty     INT,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- 4. orders
CREATE TABLE orders (
    order_id      INT AUTO_INCREMENT PRIMARY KEY,
    customer_id   INT,
    order_date    DATE,
    status        VARCHAR(20),
    shipping_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 5. order_items
CREATE TABLE order_items (
    item_id       INT AUTO_INCREMENT PRIMARY KEY,
    order_id      INT,
    product_id    INT,
    quantity      INT,
    unit_price    DECIMAL(10, 2),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);


-- ── Sample data ──────────────────────────────────────────────

INSERT INTO customers (first_name, last_name, email, city, signup_date) VALUES
('Priya',  'Sharma', 'priya@example.com',  'Chennai',   '2022-01-15'),
('Arjun',  'Mehta',  'arjun@example.com',  'Mumbai',    '2022-03-22'),
('Sneha',  'Rao',    'sneha@example.com',  'Bangalore', '2022-05-10'),
('Karan',  'Singh',  'karan@example.com',  'Delhi',     '2022-07-01'),
('Divya',  'Nair',   'divya@example.com',  'Hyderabad', '2022-08-18'),
('Rahul',  'Verma',  'rahul@example.com',  'Pune',      '2022-09-05'),
('Anita',  'Patel',  'anita@example.com',  'Ahmedabad', '2023-01-12'),
('Vikram', 'Joshi',  'vikram@example.com', 'Chennai',   '2023-02-28'),
('Meera',  'Kumar',  'meera@example.com',  'Mumbai',    '2023-04-14'),
('Suresh', 'Pillai', 'suresh@example.com', 'Bangalore', '2023-06-30');

INSERT INTO categories (category_name) VALUES
('Electronics'), ('Clothing'), ('Home & Kitchen'), ('Books'), ('Sports');

INSERT INTO products (product_name, category_id, price, stock_qty) VALUES
('Wireless Earbuds',   1, 2499.00, 150),
('Smart Watch',        1, 8999.00,  80),
('Cotton T-Shirt',     2,  599.00, 300),
('Running Shoes',      5, 3499.00, 120),
('Non-stick Pan Set',  3, 1899.00,  90),
('Python Programming', 4,  799.00, 200),
('Yoga Mat',           5,  999.00, 175),
('Bluetooth Speaker',  1, 3999.00,  60),
('Denim Jeans',        2, 1499.00, 200),
('Air Fryer',          3, 5999.00,  45);

INSERT INTO orders (customer_id, order_date, status, shipping_date) VALUES
(1,  '2023-01-10', 'completed', '2023-01-13'),
(2,  '2023-01-18', 'completed', '2023-01-21'),
(3,  '2023-02-05', 'completed', '2023-02-08'),
(1,  '2023-02-20', 'completed', '2023-02-23'),
(4,  '2023-03-11', 'cancelled', NULL),
(5,  '2023-03-25', 'completed', '2023-03-28'),
(6,  '2023-04-02', 'refunded',  '2023-04-05'),
(2,  '2023-04-15', 'completed', '2023-04-18'),
(7,  '2023-05-01', 'completed', '2023-05-04'),
(3,  '2023-05-22', 'completed', '2023-05-25'),
(8,  '2023-06-10', 'completed', '2023-06-13'),
(1,  '2023-06-30', 'completed', '2023-07-03'),
(9,  '2023-07-15', 'cancelled', NULL),
(10, '2023-07-28', 'completed', '2023-07-31'),
(4,  '2023-08-05', 'completed', '2023-08-08'),
(5,  '2023-08-20', 'refunded',  '2023-08-23'),
(6,  '2023-09-03', 'completed', '2023-09-06'),
(2,  '2023-09-18', 'completed', '2023-09-21'),
(7,  '2023-10-05', 'completed', '2023-10-08'),
(8,  '2023-10-22', 'completed', '2023-10-25');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1,  1, 1, 2499.00), (1,  6, 2,  799.00),
(2,  2, 1, 8999.00),
(3,  3, 3,  599.00), (3,  9, 1, 1499.00),
(4,  8, 1, 3999.00),
(5,  4, 1, 3499.00),
(6,  5, 1, 1899.00), (6,  7, 2,  999.00),
(7,  10,1, 5999.00),
(8,  1, 2, 2499.00), (8,  3, 1,  599.00),
(9,  4, 1, 3499.00), (9,  7, 1,  999.00),
(10, 2, 1, 8999.00),
(11, 6, 3,  799.00), (11, 9, 1, 1499.00),
(12, 8, 1, 3999.00), (12, 5, 1, 1899.00),
(13, 3, 2,  599.00),
(14, 10,1, 5999.00),
(15, 1, 1, 2499.00), (15, 4, 1, 3499.00),
(16, 7, 2,  999.00),
(17, 2, 1, 8999.00), (17, 6, 1,  799.00),
(18, 5, 1, 1899.00),
(19, 3, 4,  599.00), (19, 9, 2, 1499.00),
(20, 8, 1, 3999.00), (20, 1, 1, 2499.00);


-- ============================================================
--  MODULE 1 : SALES PERFORMANCE ANALYSIS
-- ============================================================

-- Q1.1  Monthly revenue (completed orders only)
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m')         AS month,
    COUNT(DISTINCT o.order_id)                 AS total_orders,
    SUM(oi.quantity * oi.unit_price)           AS revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) /
        COUNT(DISTINCT o.order_id), 2
    )                                          AS avg_order_value
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'completed'
GROUP BY month
ORDER BY month;


-- Q1.2  Month-over-month revenue growth (window function)
WITH monthly AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m')      AS month,
        SUM(oi.quantity * oi.unit_price)        AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status = 'completed'
    GROUP BY month
)
SELECT
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY month)         AS prev_month_revenue,
    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY month))
        / NULLIF(LAG(revenue) OVER (ORDER BY month), 0) * 100
    , 1)                                        AS mom_growth_pct
FROM monthly
ORDER BY month;


-- Q1.3  Top 5 best-selling products by revenue
SELECT
    p.product_name,
    c.category_name,
    SUM(oi.quantity)                           AS units_sold,
    SUM(oi.quantity * oi.unit_price)           AS total_revenue
FROM order_items oi
JOIN orders     o  ON oi.order_id   = o.order_id
JOIN products   p  ON oi.product_id = p.product_id
JOIN categories c  ON p.category_id = c.category_id
WHERE o.status = 'completed'
GROUP BY p.product_name, c.category_name
ORDER BY total_revenue DESC
LIMIT 5;


-- Q1.4  Revenue share by category
SELECT
    c.category_name,
    SUM(oi.quantity * oi.unit_price)           AS category_revenue,
    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100.0
        / SUM(SUM(oi.quantity * oi.unit_price)) OVER ()
    , 1)                                        AS revenue_share_pct
FROM order_items oi
JOIN orders     o  ON oi.order_id   = o.order_id
JOIN products   p  ON oi.product_id = p.product_id
JOIN categories c  ON p.category_id = c.category_id
WHERE o.status = 'completed'
GROUP BY c.category_name
ORDER BY category_revenue DESC;


-- Q1.5  Running cumulative revenue
WITH monthly AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m')      AS month,
        SUM(oi.quantity * oi.unit_price)        AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.status = 'completed'
    GROUP BY month
)
SELECT
    month,
    revenue,
    SUM(revenue) OVER (ORDER BY month)         AS cumulative_revenue
FROM monthly
ORDER BY month;


-- ============================================================
--  MODULE 2 : CUSTOMER SEGMENTATION & BEHAVIOR
-- ============================================================

-- Q2.1  RFM analysis
WITH rfm_base AS (
    SELECT
        c.customer_id,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        MAX(o.order_date)                       AS last_order_date,
        COUNT(DISTINCT o.order_id)              AS frequency,
        SUM(oi.quantity * oi.unit_price)        AS monetary
    FROM customers c
    JOIN orders      o  ON c.customer_id  = o.customer_id
    JOIN order_items oi ON o.order_id     = oi.order_id
    WHERE o.status = 'completed'
    GROUP BY c.customer_id, customer_name
),
rfm_scores AS (
    SELECT *,
        DATEDIFF('2023-11-01', last_order_date) AS recency_days,
        NTILE(3) OVER (ORDER BY DATEDIFF('2023-11-01', last_order_date)) AS r_score,
        NTILE(3) OVER (ORDER BY frequency)                                AS f_score,
        NTILE(3) OVER (ORDER BY monetary)                                 AS m_score
    FROM rfm_base
)
SELECT
    customer_name,
    recency_days,
    frequency,
    ROUND(monetary, 2)                         AS monetary,
    r_score, f_score, m_score,
    CASE
        WHEN r_score = 1 AND f_score = 3 THEN 'Champions'
        WHEN r_score <= 2 AND f_score >= 2 THEN 'Loyal'
        WHEN r_score = 1 AND f_score = 1  THEN 'New customer'
        WHEN r_score = 3                  THEN 'At risk'
        ELSE 'Needs attention'
    END                                        AS segment
FROM rfm_scores
ORDER BY monetary DESC;


-- Q2.2  Repeat vs one-time buyers
SELECT
    CASE
        WHEN order_count = 1 THEN 'One-time buyer'
        WHEN order_count = 2 THEN 'Returning buyer'
        ELSE 'Loyal buyer (3+)'
    END                                        AS buyer_type,
    COUNT(*)                                   AS customer_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS pct
FROM (
    SELECT customer_id, COUNT(*) AS order_count
    FROM orders
    WHERE status = 'completed'
    GROUP BY customer_id
) t
GROUP BY buyer_type
ORDER BY customer_count DESC;


-- Q2.3  Average revenue per customer by city
SELECT
    cu.city,
    COUNT(DISTINCT cu.customer_id)             AS customers,
    COUNT(DISTINCT o.order_id)                 AS total_orders,
    ROUND(
        SUM(oi.quantity * oi.unit_price)
        / COUNT(DISTINCT cu.customer_id)
    , 2)                                        AS avg_revenue_per_customer
FROM customers   cu
JOIN orders      o  ON cu.customer_id = o.customer_id
JOIN order_items oi ON o.order_id     = oi.order_id
WHERE o.status = 'completed'
GROUP BY cu.city
ORDER BY avg_revenue_per_customer DESC;


-- Q2.4  Customer lifetime value (multi-order customers)
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name)     AS customer_name,
    COUNT(DISTINCT o.order_id)                  AS total_orders,
    SUM(oi.quantity * oi.unit_price)            AS total_spent,
    ROUND(
        SUM(oi.quantity * oi.unit_price)
        / NULLIF(TIMESTAMPDIFF(MONTH, MIN(o.order_date), MAX(o.order_date)), 0)
    , 2)                                        AS monthly_spend_rate
FROM customers   c
JOIN orders      o  ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id    = oi.order_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, customer_name
HAVING COUNT(DISTINCT o.order_id) > 1
ORDER BY total_spent DESC;


-- ============================================================
--  MODULE 3 : PRODUCT & INVENTORY ANALYSIS
-- ============================================================

-- Q3.1  Refund / cancellation rate per product
SELECT
    p.product_name,
    COUNT(DISTINCT CASE WHEN o.status = 'completed' THEN o.order_id END) AS completed,
    COUNT(DISTINCT CASE WHEN o.status = 'refunded'  THEN o.order_id END) AS refunded,
    COUNT(DISTINCT CASE WHEN o.status = 'cancelled' THEN o.order_id END) AS cancelled,
    ROUND(
        COUNT(DISTINCT CASE WHEN o.status IN ('refunded','cancelled') THEN o.order_id END)
        * 100.0 / COUNT(DISTINCT o.order_id)
    , 1)                                        AS issue_rate_pct
FROM products    p
JOIN order_items oi ON p.product_id  = oi.product_id
JOIN orders       o ON oi.order_id   = o.order_id
GROUP BY p.product_name
ORDER BY issue_rate_pct DESC;


-- Q3.2  Low stock alert
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.stock_qty,
    SUM(oi.quantity)                           AS total_sold,
    CASE
        WHEN p.stock_qty < 60  THEN 'Reorder now'
        WHEN p.stock_qty < 100 THEN 'Monitor'
        ELSE 'OK'
    END                                        AS stock_status
FROM products    p
JOIN categories  c  ON p.category_id = c.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id AND o.status = 'completed'
GROUP BY p.product_id, p.product_name, c.category_name, p.stock_qty
ORDER BY p.stock_qty ASC;


-- Q3.3  Products ranked by revenue within each category
SELECT
    c.category_name,
    p.product_name,
    SUM(oi.quantity * oi.unit_price)           AS revenue,
    RANK() OVER (
        PARTITION BY c.category_name
        ORDER BY SUM(oi.quantity * oi.unit_price) DESC
    )                                          AS rank_in_category
FROM order_items oi
JOIN orders     o  ON oi.order_id   = o.order_id
JOIN products   p  ON oi.product_id = p.product_id
JOIN categories c  ON p.category_id = c.category_id
WHERE o.status = 'completed'
GROUP BY c.category_name, p.product_name
ORDER BY c.category_name, rank_in_category;


-- Q3.4  Frequently bought together
SELECT
    pa.product_name                            AS name_a,
    pb.product_name                            AS name_b,
    COUNT(*)                                   AS times_bought_together
FROM order_items a
JOIN order_items b  ON a.order_id   = b.order_id
                    AND a.product_id < b.product_id
JOIN products   pa  ON a.product_id = pa.product_id
JOIN products   pb  ON b.product_id = pb.product_id
GROUP BY pa.product_name, pb.product_name
HAVING COUNT(*) > 1
ORDER BY times_bought_together DESC
LIMIT 10;


-- ============================================================
--  MODULE 4 : OPERATIONAL KPIs & EXECUTIVE SUMMARY
-- ============================================================

-- Q4.1  Average fulfillment time by month
SELECT
    DATE_FORMAT(order_date, '%Y-%m')           AS month,
    ROUND(AVG(DATEDIFF(shipping_date, order_date)), 1) AS avg_days_to_ship,
    MIN(DATEDIFF(shipping_date, order_date))   AS min_days,
    MAX(DATEDIFF(shipping_date, order_date))   AS max_days
FROM orders
WHERE status = 'completed'
  AND shipping_date IS NOT NULL
GROUP BY month
ORDER BY month;


-- Q4.2  Order status distribution
SELECT
    status,
    COUNT(*)                                   AS order_count,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS pct
FROM orders
GROUP BY status
ORDER BY order_count DESC;


-- Q4.3  Executive summary (single-query dashboard)
SELECT
    SUM(oi.quantity * oi.unit_price)           AS total_revenue,
    COUNT(DISTINCT o.order_id)                 AS total_orders,
    COUNT(DISTINCT o.customer_id)              AS unique_customers,
    ROUND(SUM(oi.quantity * oi.unit_price)
        / COUNT(DISTINCT o.order_id), 2)       AS avg_order_value,
    ROUND(SUM(oi.quantity * oi.unit_price)
        / COUNT(DISTINCT o.customer_id), 2)    AS revenue_per_customer
FROM orders      o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.status = 'completed';


-- Q4.4  Weekly order trend
SELECT
    DATE(order_date - INTERVAL WEEKDAY(order_date) DAY) AS week_start,
    COUNT(*)                                            AS total_orders,
    SUM(CASE WHEN status = 'completed' THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled
FROM orders
GROUP BY week_start
ORDER BY week_start;
