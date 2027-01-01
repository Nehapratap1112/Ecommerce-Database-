

-- 1. CREATE DATABASE

CREATE DATABASE ecommerce_db1;

USE ecommerce_db1;


-- 2. CREATE CUSTOMERS TABLE

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    email VARCHAR(100)
);


-- 3. CREATE PRODUCTS TABLE

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);


-- 4. CREATE ORDERS TABLE

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    order_status VARCHAR(30),
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);


-- 5. CREATE ORDER DETAILS TABLE

CREATE TABLE order_details (
    detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);


-- 6. INSERT CUSTOMER RECORDS

INSERT INTO customers VALUES
(1, 'Rahul', 'Bengaluru', 'rahul@gmail.com'),
(2, 'Priya', 'Mumbai', 'priya@gmail.com'),
(3, 'Amit', 'Pune', 'amit@gmail.com'),
(4, 'Sneha', 'Delhi', 'sneha@gmail.com'),
(5, 'Neha', 'Kolhapur', 'neha@gmail.com'),
(6, 'Rohan', 'Bengaluru', 'rohan@gmail.com');


-- 7. INSERT PRODUCT RECORDS

INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 55000, 20),
(102, 'Mobile', 'Electronics', 20000, 30),
(103, 'Headphones', 'Accessories', 1500, 50),
(104, 'Keyboard', 'Accessories', 1200, 40),
(105, 'Shoes', 'Fashion', 2500, 25),
(106, 'Watch', 'Fashion', 3000, 15);


-- 8. INSERT ORDER RECORDS

INSERT INTO orders VALUES
(1001, 1, '2026-05-01', 'Delivered'),
(1002, 2, '2026-05-03', 'Delivered'),
(1003, 3, '2026-05-05', 'Pending'),
(1004, 4, '2026-05-07', 'Cancelled'),
(1005, 5, '2026-05-10', 'Delivered'),
(1006, 6, '2026-05-12', 'Delivered'),
(1007, 1, '2026-06-01', 'Delivered');


-- 9. INSERT ORDER DETAILS

INSERT INTO order_details VALUES
(1, 1001, 101, 1),
(2, 1001, 103, 2),
(3, 1002, 102, 1),
(4, 1003, 104, 2),
(5, 1004, 105, 1),
(6, 1005, 106, 2),
(7, 1006, 103, 3),
(8, 1007, 101, 1);


-- 10. UPDATE RECORDS

UPDATE customers
SET city = 'Nashik'
WHERE customer_id = 5;

UPDATE products
SET price = 57000
WHERE product_id = 101;

UPDATE orders
SET order_status = 'Delivered'
WHERE order_id = 1003;


-- 11. DELETE RECORDS

DELETE FROM order_details
WHERE detail_id = 8;

DELETE FROM orders
WHERE order_id = 1007;


-- 12. RETRIEVE RECORDS

SELECT * FROM customers;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_details;


-- 13. FILTERING USING WHERE

SELECT * FROM products
WHERE price > 5000;

SELECT * FROM customers
WHERE city = 'Bengaluru';

SELECT * FROM orders
WHERE order_status = 'Delivered';

SELECT * FROM products
WHERE price BETWEEN 1000 AND 10000;


-- 14. SORTING USING ORDER BY

SELECT * FROM products
ORDER BY price DESC;

SELECT * FROM customers
ORDER BY customer_name ASC;

SELECT * FROM products
ORDER BY price DESC
LIMIT 3;


-- 15. AGGREGATE FUNCTIONS

SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_products
FROM products;

SELECT AVG(price) AS average_price
FROM products;

SELECT MAX(price) AS highest_price
FROM products;

SELECT MIN(price) AS lowest_price
FROM products;

SELECT SUM(stock) AS total_stock
FROM products;


-- 16. GROUP BY QUERIES

SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

SELECT category, COUNT(*) AS total_products
FROM products
GROUP BY category;

SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category;

SELECT category, AVG(price) AS average_price
FROM products
GROUP BY category
HAVING AVG(price) > 2000;


-- 17. INNER JOIN

SELECT
    customers.customer_name,
    orders.order_id,
    orders.order_date,
    orders.order_status
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;


-- 18. LEFT JOIN

SELECT
    customers.customer_name,
    orders.order_id
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;


-- 19. PRODUCT SALES DETAILS

SELECT
    products.product_name,
    order_details.quantity,
    products.price,
    (order_details.quantity * products.price) AS total_amount
FROM order_details
INNER JOIN products
ON order_details.product_id = products.product_id;


-- 20. MULTIPLE JOIN

SELECT
    c.customer_name,
    o.order_id,
    p.product_name,
    od.quantity,
    p.price,
    (od.quantity * p.price) AS total_amount
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_details od
ON o.order_id = od.order_id
INNER JOIN products p
ON od.product_id = p.product_id;


-- 21. TOTAL SALES REVENUE

SELECT
    SUM(od.quantity * p.price) AS total_revenue
FROM order_details od
JOIN products p
ON od.product_id = p.product_id
JOIN orders o
ON od.order_id = o.order_id
WHERE o.order_status = 'Delivered';


-- 22. BEST-SELLING PRODUCTS

SELECT
    p.product_name,
    SUM(od.quantity) AS total_quantity
FROM products p
JOIN order_details od
ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY total_quantity DESC;


-- 23. CUSTOMER-WISE TOTAL SPENDING

SELECT
    c.customer_name,
    SUM(od.quantity * p.price) AS total_spending
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN order_details od
ON o.order_id = od.order_id
JOIN products p
ON od.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;



