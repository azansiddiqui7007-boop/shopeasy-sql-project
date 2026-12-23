-- ShopEasy | Step 1: create tables
-- Usage: psql -d shopeasy -f sql/01_schema.sql

DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
		customer_id INT PRIMARY KEY,
		first_name VARCHAR(50) NOT NULL,
		last_name VARCHAR(50),
		email VARCHAR(70),
		phone VARCHAR(15),
		city VARCHAR(50),
		state VARCHAR(50),
		signup_date DATE,
		loyalty_tier VARCHAR(50)
		);

DROP TABLE IF EXISTS products;
CREATE TABLE products(
		product_id INT PRIMARY KEY,
		product_name VARCHAR(50) NOT NULL,
		category VARCHAR(50),
		brand VARCHAR(50),
		unit_price NUMERIC(10,2),
		cost_price NUMERIC(10,2),
		stock_qty INT
		);

DROP TABLE IF EXISTS orders;
CREATE TABLE orders(
		order_id INT PRIMARY KEY,
		customer_id INT REFERENCES customers(customer_id),
		order_date DATE,
		ship_date DATE,
		status VARCHAR(25),
		payment_method VARCHAR(25)
		);

DROP TABLE IF EXISTS order_items;
CREATE TABLE order_items(
		order_item_id INT PRIMARY KEY,
		order_id INT REFERENCES orders(order_id),
		product_id INT REFERENCES products(product_id),
		quantity INT,
		discount_pct INT DEFAULT 0
		);

DROP TABLE IF EXISTS reviews;
CREATE TABLE reviews(
		review_id INT PRIMARY KEY,
		product_id INT REFERENCES products(product_id),
		customer_id INT REFERENCES customers(customer_id),
		rating INT CHECK (rating BETWEEN 1 AND 5),
		review_date DATE,
		review_text VARCHAR(80)
		);
