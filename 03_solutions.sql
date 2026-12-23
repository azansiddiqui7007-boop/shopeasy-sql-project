-- ShopEasy | Step 3: solutions to the 33 practice tasks (14 beginner, 19 intermediate)

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM reviews;

--########### Beginner Tasks (1 to 14)
--Concepts: SELECT, WHERE, ORDER BY, DISTINCT, IN, BETWEEN, LIKE, NULL,
--aggregate functions, LIMIT, GROUP

--Task-1: View all customers
SELECT * FROM customers;

-- Task 2: Select specific columns
--Show only the first_name, last_name and city of all customers.
SELECT first_name, last_name, city
FROM customers;

--Task 3: Filter rows with WHERE
--List the customer_id, first_name, last_name and email of customers who live in Kanpur.
SELECT customer_id, first_name, last_name, email
FROM customers
WHERE city = 'Kanpur';

--Task 4: Sorting results
--List the product_name, category and unit_price of products costing more than 2000, most expensive first.
SELECT product_name, category, unit_price
FROM products
WHERE cost_price > 2000
ORDER BY cost_price DESC;

--Task 5: Unique values
--Find the list of unique cities where customers live, sorted alphabetically.
SELECT DISTINCT city
FROM customers
ORDER BY city ASC;

--Task 6: IN operator
--Show the product_name, category and unit_price of all products
--in the 'Electronics' or 'Sports' categories, sorted by category and then product name.
SELECT product_name, category, unit_price
FROM products
WHERE category IN ('Electronics', 'Sports')
ORDER BY category, product_name

--Task 7: Handling NULL values
--Find customers who have not provided a phone number. Show customer_id, first_name and last_name
SELECT customer_id, first_name, last_name
FROM customers
WHERE phone is NULL;

--Task 8: BETWEEN and AND
--Show products priced between 1000 and 3000 (inclusive) 
--that are currently in stock (stock_qty above 0). Sort by unit_price.
SELECT * FROM products
WHERE unit_price BETWEEN 1000 AND 3000
AND stock_qty > 6
ORDER BY unit_price DESC;

--Task 9: Pattern matching with LIKE
--List customers whose first name starts with the letter 'A'. Sort by first_name.
SELECT first_name, last_name
FROM customers
WHERE first_name LIKE 'A%'
ORDER BY first_name;

--Task 10: Aggregate functions
--In a single query, show the total number of products,
--the average unit_price (rounded to 2 decimals), the lowest price and the highest price.
SELECT COUNT(*) AS total_products,
		ROUND(AVG(unit_price),2) AS avg_price,
		MIN(unit_price) AS lowest_price,
		MAX(unit_price) AS highest_price
FROM products;

--Task 11: LIMIT
--Show the 5 most expensive products (product_name and unit_price).
SELECT product_name, unit_price
FROM products
ORDER BY unit_price DESC
LIMIT 5;

--Task 12: Calculated columns
--For every product show product_name, unit_price, cost_price,
--the profit (unit_price minus cost_price) and the margin percentage
--(profit / unit_price * 100, rounded to 1 decimal). Sort by margin percentage, highest first.
SELECT product_name, unit_price, cost_price,
		unit_price - cost_price AS profit,
		ROUND((unit_price - cost_price)/unit_price * 100, 1) AS margin_pct
FROM products
ORDER BY 5 DESC;

--Task 13: GROUP BY
--Count how many customers belong to each loyalty_tier. Show the tier with the most customers first.
SELECT loyalty_tier, COUNT(*) AS total_customers
FROM customers
GROUP BY loyalty_tier
ORDER BY total_customers DESC;

--Task 14: Filtering by date
--Count orders by status for orders placed during the calendar year 2025.
--Show the most common status first
SELECT status, COUNT(*) AS order_count
FROM orders
WHERE order_date >= '2025-01-01'
AND order_date <= '2025-12-31'
GROUP BY status
ORDER BY order_count DESC;

--##################Intermediate Tasks (15 to 33)
--Concepts: JOINs, LEFT JOIN, HAVING, subqueries, CASE,
--EXISTS, CTEs, window functions, COALESCE, transactions and views.
SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM reviews;

--Task 15: INNER JOIN (two tables)
--List every order with its order_id, order_date,the customer's full name
--(first and last name joined with a space) and the order status. Sort by order_id.
SELECT o.order_id, o.order_date,
		c.first_name || ' ' || c.last_name AS customer_name,
		o.status
FROM orders o JOIN customers c
ON o.customer_id = c.customer_id
ORDER BY o.order_id;

--Task 16: Join with a calculation
--For every row in order_items show order_id, product_name, quantity,
--unit_price,discount_pct and line_total = quantity * unit_price * (1 - discount_pct/100),
--rounded to 2 decimals. Sort by order_id, then order_item_id.
SELECT i.order_id, p.product_name, i.quantity,
		p.unit_price, i.discount_pct,
		ROUND(i.quantity * p.unit_price * (1-i.discount_pct), 2) AS line_total
FROM order_items i
JOIN products p ON p.product_id = i.product_id
ORDER BY i.order_id, i.order_item_id;

--Task 17: Joining three tables with GROUP BY
--Calculate the total revenue per product category, counting only orders with status 'Delivered'.
--Round to 2 decimals and show the highest revenue first.
SELECT p.category,
		ROUND(SUM(i.quantity*p.unit_price*(1-i.discount_pct/100.00)),2) AS total_revenue
FROM order_items i
JOIN orders o ON o.order_id = i.order_id
JOIN products p ON p.product_id = i.product_id
WHERE o.status = 'Delivered'
GROUP BY p.category
ORDER BY total_revenue DESC;

--Task 18: LEFT JOIN to find missing rows
--Find customers who have never placed an order. Show customer_id, first_name, last_name
--and signup_date.
SELECT c.customer_id, c.first_name, c.last_name, c.signup_date
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id is NULL;

--Task 19: Products with no reviews
--List products that have fewer than 3 reviews (including products with none).
--Show product_name and review_count, fewest reviews first, then by product_name.
SELECT p.product_name, COUNT(r.review_id) AS review_count
FROM products p 
JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_name
HAVING COUNT(r.review_id) < 3
ORDER BY review_count, product_name

--Task 20: HAVING clause
--Find customers whose total spend on 'Delivered' orders is more than 20000.
--Show customer_id, full name and total_spent (2 decimals), highest first.
SELECT c.customer_id, c.first_name || ' ' || c.last_name AS customer_name,
		ROUND(SUM(i.quantity * p.unit_price * (1 - i.discount_pct / 100.0)),2) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items i ON o.order_id = i.order_id
JOIN products p ON p.product_id = i.product_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(i.quantity * p.unit_price * (1 - i.discount_pct / 100.0)) > 20000
ORDER BY total_spent DESC;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM reviews;

--Task 21: Monthly revenue
--Show monthly revenue for 2025 (format the month as 'YYYY-MM'), counting only 'Delivered' orders.
--Sort by month.
SELECT TO_CHAR(o.order_date, 'YYYY-MM') AS month,
		ROUND(SUM(p.unit_price * i.quantity * (1 - i.discount_pct / 100.0)), 2) AS revenue
FROM order_items i 
JOIN orders o ON o.order_id = i.order_id
JOIN products p ON p.product_id = i.product_id
WHERE o.status = 'Delivered'
AND   o.order_date >= '2025-01-01'
AND   o.order_date <= '2025-12-31'
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY month;

--Task 22: Average rating per product
--For products with at least 3 reviews, show product_name, number of reviews and the average rating
--(1 decimal). Show the best-rated products first; break ties by review count (higher first).
SELECT p.product_name,
		COUNT(r.review_id) AS review_count,
		ROUND(AVG(r.rating),1) AS avg_rating
FROM products p
JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_name
HAVING  COUNT(r.review_id) >= 3
ORDER BY avg_rating DESC, review_count DESC;

--Task 23: Subquery
--List products whose unit_price is higher than the average unit_price of their own category.
--Show product_name, category and unit_price, sorted by category and price (highest first).
SELECT p.product_name, p.category, p.unit_price
FROM products p
WHERE p.unit_price > (
				SELECT AVG(unit_price)
				FROM products
				WHERE category = p.category
				)
ORDER BY p.category ASC,
		p.unit_price DESC;

--Task 24: CASE expression
--Classify products into price bands: 'Budget' (below 1000), 'Mid-range' (1000 to 2999)
--and 'Premium' (3000 and above). Show each band with the number of products in it,
--ordered by product count (highest first).
SELECT CASE
		WHEN unit_price < 1000 THEN 'Budget'
		WHEN unit_price < 3000 THEN 'Mid-range'
		ELSE 'Premium'
		END AS price_band,
		COUNT(*) AS product_count
FROM products
GROUP BY price_band
ORDER BY product_count DESC;

--Task 25: Average shipping time
--For orders that have a ship_date, calculate the average number of days between order_date and
--ship_date for each payment_method (2 decimals). Show the slowest method first.
SELECT payment_method,
		ROUND(AVG(ship_date - order_date), 2) AS avg_shipping_time
FROM orders
WHERE ship_date is NOT NULL
GROUP BY payment_method
ORDER BY avg_shipping_time DESC;

--Task 26: Conditional counting
--For each payment_method show total orders, cancelled orders and
--the cancellation rate as a percentage (1 decimal). Sort by cancellation rate, highest first.
SELECT payment_method,
		COUNT(*) as total_orders,
		COUNT(*) FILTER (WHERE status = 'Cancelled') as cancelled_orders,
		ROUND(100.0 * COUNT(*) FILTER (WHERE status = 'Cancelled')
		/ COUNT(*), 1) AS cancellation_rate
FROM orders
GROUP BY payment_method
ORDER BY cancellation_rate DESC;

--Task 27: EXISTS
--Find customers who have bought at least one product from the 'Books' category in any order.
--Show customer_id, first_name and last_name, sorted by customer_id.
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items i ON i.order_id = o.order_id
JOIN products p ON p.product_id = i.product_id
WHERE p.category = 'Books'
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING   COUNT(o.order_id) >= 1
ORDER BY customer_id;

-- OR --
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
WHERE EXISTS (
		SELECT 1
		FROM orders o
		JOIN order_items i ON o.order_id = i.order_id
		JOIN products p ON p.product_id = i.product_id
		WHERE p.category = 'Books'
		AND c.customer_id = o.customer_id
)
ORDER BY customer_id;

SELECT * FROM customers;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM reviews;

--Task 28: Joining reviews, customers and products
--List all reviews with a rating of 2 or lower. Show the customer's full name, product_name,
--rating and review_text. Sort by rating, then review_date.
SELECT c.first_name || ' ' || c.last_name AS customer_name,
		p.product_name, r.rating, r.review_text AS review
FROM customers c
JOIN reviews r ON c.customer_id = r.customer_id
JOIN products p ON p.product_id = r.product_id
WHERE r.rating <= 2
ORDER BY rating, review_date;

--Task 29: CTE and window function: RANK
--Using orders that are not 'Cancelled', calculate revenue per product.
--Then show the top 2 productsin each category by revenue, with their rank.
--Columns: category, product_name, revenue,rank_in_category.
WITH prod_rev AS(
	SELECT p.product_name, p.category,
		ROUND(SUM (p.unit_price * i.quantity * (1 - i.discount_pct / 100.0)), 2) AS revenue
	FROM products p 
	JOIN order_items i ON p.product_id = i.product_id
	JOIN orders o ON o.order_id = i.order_id
	WHERE o.status <> 'Cancelled'
	GROUP BY 1, 2
	),
ranked AS(
	SELECT *,
	RANK () OVER (PARTITION BY category ORDER BY revenue DESC) AS rank_in_category
	FROM prod_rev
	)
SELECT category, product_name, revenue, rank_in_category
FROM ranked
WHERE rank_in_category <= 2
ORDER BY category, rank_in_category;

--Task 30: Running total
--Using 'Delivered' orders in 2025, show each month's revenue and the cumulative (running)
--revenue up to that month. Columns: month, revenue, running_revenue.
WITH monthly_rev AS(
		SELECT TO_CHAR(o.order_date, 'YYYY-MM') AS month,
		ROUND(SUM(p.unit_price * i.quantity * (1 - i.discount_pct / 100.0)), 2) AS revenue
		FROM orders o
		JOIN order_items i ON o.order_id = i.order_id
		JOIN products p ON p.product_id = i.product_id
		WHERE o.status = 'Delivered'
		AND   o.order_date >= '2025-01-01'
		AND   o.order_date <= '2025-12-31'
		GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
		)
SELECT month, revenue,
		ROUND(SUM(revenue) OVER (ORDER BY month), 2) AS running_rev
FROM monthly_rev
ORDER BY month;

--Task 31: Customer summary with COALESCE
--Build a summary for every customer (including those with no orders): customer_id, full name,
--number of orders, total quantity of items bought (use 0 where none) and
--the date of their most recent order.
--Show the 10 customers with the most orders first (ties by customer_id).
SELECT
	c.customer_id,
	c.first_name || ' ' || c.last_name AS customer_name,
	COUNT(DISTINCT o.order_id)				   AS order_count,
	COALESCE(SUM(i.quantity), 0) 	   AS total_items,
	MAX(o.order_date) 				   AS recent_order_date
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items i ON o.order_id = i.order_id
GROUP BY c.customer_id,
		 c.first_name || ' ' || c.last_name
ORDER BY order_count DESC, customer_id
LIMIT 10;

--Task 32: INSERT, UPDATE and transactions
--Inside a transaction (BEGIN ... ROLLBACK so the practice data stays unchanged): 
BEGIN;
--(a) insert a new customer with customer_id 61 (Rohit Saxena, rohit.saxena61@example.com, no phone,
--Kanpur, Uttar Pradesh, signup 2025-12-18, 'Bronze'); 
INSERT INTO customers (customer_id, first_name, last_name, email, phone, city,
						state, signup_date, loyalty_tier)
VALUES (61, 'Rohit', 'Saxena', 'rohitsaxena.61@example.com', NULL, 'Kanpur',
		'Uttar Pradesh', '2025-12-18', 'Bronze');

--(b) raise the unit_price of all 'Books' by 10%;
UPDATE products
SET unit_price = ROUND(unit_price * 1.10, 2)
WHERE category = 'Books';

--(c) change loyalty_tier to 'Silver' for all 'Bronze' customers living in Kanpur;
UPDATE customers
SET loyalty_tier = 'Silver'
WHERE city = 'Kanpur'
AND loyalty_tier = 'Bronze';

--(d) check the new book prices;
SELECT product_name, unit_price
FROM products
WHERE category = 'Books';

-- e) Undo everything
ROLLBACK;

--Task 33: Create a view
--Create a view named v_order_summary that shows, for each order, order_id, order_date, customer_name,
--status and order_total (rounded to 2 decimals, calculated from all items in the order).
--Then query the view to list the 5 highest-value orders.
CREATE OR REPLACE VIEW v_order_summary AS(
	SELECT o.order_id,
		   o.order_date,
		   c.first_name || ' ' || c.last_name AS customer_name,
		   status,
		   ROUND(SUM(p.unit_price * i.quantity * (1 - i.discount_pct / 100.0)), 2) AS order_total
	FROM orders o
	JOIN customers c ON c.customer_id = o.customer_id
	JOIN order_items i ON o.order_id = i.order_id
	JOIN products p ON p.product_id = i.product_id
	GROUP BY o.order_id, o.order_date, c.first_name, c.last_name, status
	);

SELECT * 
FROM v_order_summary
ORDER BY order_total DESC
LIMIT 5;
