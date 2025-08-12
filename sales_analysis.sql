create database salesdb;

use salesdb;

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  order_date DATE,
  amount DECIMAL(10,2),
  product_id INT,
  customer_id INT,
  region VARCHAR(20)
);

INSERT INTO orders VALUES
(1,  '2025-01-15', 100.00, 101, 201, 'North'),
(2,  '2025-01-20', 200.00, 102, 202, 'South'),
(3,  '2025-02-10', 150.00, 101, 201, 'North'),
(4,  '2025-02-15', 300.00, 103, 203, 'East'),
(5,  '2025-03-05', 250.00, 104, 204, 'West'),
(6,  '2025-03-15', 350.00, 105, 205, 'South'),
(7,  '2025-03-20', 400.00, 101, 202, 'South'),
(8,  '2025-04-10', 500.00, 102, 206, 'North'),
(9,  '2025-04-15', 450.00, 103, 207, 'East'),
(10, '2025-05-05', 600.00, 104, 208, 'West'),
(11, '2025-05-15', 700.00, 105, 209, 'North'),
(12, '2025-06-10', 800.00, 101, 210, 'South'),
(13, '2025-06-12', 650.00, 102, 211, 'East'),
(14, '2025-06-20', 720.00, 103, 212, 'West'),
(15, '2025-07-01', 810.00, 104, 213, 'North');

# Monthly revenue by region (region-wise sales trend)
SELECT
  EXTRACT(YEAR FROM order_date) AS order_year,
  EXTRACT(MONTH FROM order_date) AS order_month,
  SUM(amount) AS total_revenue,
  COUNT(DISTINCT order_id) AS order_volume
FROM orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

# Top 3 products by revenue
SELECT
  product_id,
  SUM(amount) AS total_revenue
FROM orders
GROUP BY product_id
ORDER BY total_revenue DESC
LIMIT 3;

# Monthly average order value (AOV)
SELECT
  EXTRACT(YEAR FROM order_date) AS order_year,
  EXTRACT(MONTH FROM order_date) AS order_month,
  AVG(amount) AS avg_order_value
FROM orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;


#Monthly new customers count
SELECT
  EXTRACT(YEAR FROM order_date) AS order_year,
  EXTRACT(MONTH FROM order_date) AS order_month,
  COUNT(DISTINCT customer_id) AS new_customers
FROM orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

# Repeat customers per month
SELECT
  EXTRACT(YEAR FROM order_date) AS order_year,
  EXTRACT(MONTH FROM order_date) AS order_month,
  customer_id,
  COUNT(order_id) AS orders_count
FROM orders
GROUP BY order_year, order_month, customer_id
HAVING COUNT(order_id) > 1
ORDER BY order_year, order_month, orders_count DESC;

# Region-wise average order amount
SELECT
  region,
  AVG(amount) AS avg_order_value
FROM orders
GROUP BY region
ORDER BY avg_order_value DESC;

# Top customers by total spend
SELECT
  customer_id,
  SUM(amount) AS total_spent,
  COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 5;

