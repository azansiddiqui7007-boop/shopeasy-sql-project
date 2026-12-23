# ShopEasy: PostgreSQL SQL Project

A hands-on SQL project built on **PostgreSQL** using a small Indian online store database, **ShopEasy**. It contains a 5-table relational schema, CSV data, and solutions to **33 tasks** that progress from beginner queries to intermediate analytics (joins, CTEs, window functions, transactions and views).

> The data is synthetic (randomly generated), so it is safe to modify and share.

## Dataset

| Table | Rows | Primary key | Foreign keys | What it stores |
|---|---|---|---|---|
| `customers` | 60 | `customer_id` | none | Customer profile, city, signup date, loyalty tier |
| `products` | 30 | `product_id` | none | Catalogue: category, brand, selling price, cost price, stock |
| `orders` | 250 | `order_id` | `customer_id` | Order dates, status, payment method |
| `order_items` | 513 | `order_item_id` | `order_id`, `product_id` | Products, quantity and discount per order |
| `reviews` | 137 | `review_id` | `product_id`, `customer_id` | Ratings (1 to 5) and review text |

**Relationships:** one customer has many orders, one order has many order items, and one product appears in many order items and many reviews.

**Data notes**
- Order status is `Delivered`, `Shipped`, `Cancelled` or `Pending`; `ship_date` is `NULL` for cancelled and pending orders.
- `NULL`s exist in `customers.phone` and `reviews.review_text` on purpose, for NULL-handling practice.
- Line total is not stored. It is calculated as `quantity * unit_price * (1 - discount_pct / 100.0)`.
- Amounts are in Indian Rupees (₹).

## SQL concepts covered

| Level | Tasks | Concepts |
|---|---|---|
| Beginner | 1 to 14 | `SELECT`, `WHERE`, `ORDER BY`, `DISTINCT`, `IN`, `BETWEEN`, `LIKE`, `NULL` handling, aggregate functions, `LIMIT`, `GROUP BY`, calculated columns, date filtering |
| Intermediate | 15 to 33 | `INNER JOIN` / `LEFT JOIN` (up to 3 tables), `HAVING`, subqueries, `CASE`, `EXISTS`, CTEs, window functions (`RANK`, running total), `COALESCE`, `INSERT` / `UPDATE` with transactions, views |

Business questions answered include revenue by category, monthly revenue, customer lifetime spend, products with few reviews, average shipping time, cancellation rate by payment method, and top customers by spend.

## Example: order summary view (Task 33)

```sql
CREATE OR REPLACE VIEW v_order_summary AS (
    SELECT o.order_id,
           o.order_date,
           c.first_name || ' ' || c.last_name AS customer_name,
           status,
           ROUND(SUM(p.unit_price * i.quantity * (1 - i.discount_pct / 100.0)), 2) AS order_total
    FROM orders o
    JOIN customers c   ON c.customer_id = o.customer_id
    JOIN order_items i ON o.order_id = i.order_id
    JOIN products p    ON p.product_id = i.product_id
    GROUP BY o.order_id, o.order_date, c.first_name, c.last_name, status
);

SELECT * FROM v_order_summary ORDER BY order_total DESC LIMIT 5;
```

## Repository structure

```
shopeasy-sql-project/
├── data/                  # CSV files for the 5 tables
├── sql/
│   ├── 01_schema.sql      # CREATE TABLE statements
│   ├── 02_import_data.sql # loads the CSVs with \copy
│   └── 03_solutions.sql   # solutions to Tasks 1 to 33
├── docs/
│   └── PostgreSQL_Practice_Tasks.docx   # task descriptions
└── README.md
```

## How to run

Requires PostgreSQL and `psql`. Run these commands **from the repository root**:

```bash
createdb shopeasy
psql -d shopeasy -f sql/01_schema.sql
psql -d shopeasy -f sql/02_import_data.sql
psql -d shopeasy -f sql/03_solutions.sql
```

Using pgAdmin instead? Run `01_schema.sql` in the Query Tool, then load each CSV with right-click table > Import/Export Data (format CSV, header on), then run `03_solutions.sql`.

## Author

**Azan Uddin**: MBA (Business Analytics and Digital Marketing)
[LinkedIn](https://www.linkedin.com/in/azan-siddiqui-96477223a)
