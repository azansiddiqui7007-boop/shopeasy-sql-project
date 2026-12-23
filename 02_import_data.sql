-- ShopEasy | Step 2: load the CSV files from /data
-- Run this from the repository root so the relative paths resolve:
--   psql -d shopeasy -f sql/02_import_data.sql
-- (\copy runs on the client, so it works without server file permissions.)

\copy customers (customer_id, first_name, last_name, email, phone, city, state, signup_date, loyalty_tier) FROM 'data/customers.csv' CSV HEADER
\copy products (product_id, product_name, category, brand, unit_price, cost_price, stock_qty) FROM 'data/products.csv' CSV HEADER
\copy orders (order_id, customer_id, order_date, ship_date, status, payment_method) FROM 'data/orders.csv' CSV HEADER
\copy order_items (order_item_id, order_id, product_id, quantity, discount_pct) FROM 'data/order_items.csv' CSV HEADER
\copy reviews (review_id, product_id, customer_id, rating, review_date, review_text) FROM 'data/reviews.csv' CSV HEADER
