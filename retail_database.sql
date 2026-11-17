CREATE DATABASE IF NOT EXISTS mis_retail_db;
USE mis_retail_db;

CREATE TABLE customers (
 customer_id INT PRIMARY KEY,
 customer_name VARCHAR(100) NOT NULL,
 city VARCHAR(60)
);
CREATE TABLE products (
 product_id INT PRIMARY KEY,
 product_name VARCHAR(100) NOT NULL,
 category VARCHAR(60),
 unit_price DECIMAL(12,2) NOT NULL
);
CREATE TABLE orders (
 order_id INT PRIMARY KEY,
 customer_id INT NOT NULL,
 order_date DATE NOT NULL,
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
 item_id INT PRIMARY KEY,
 order_id INT NOT NULL,
 product_id INT NOT NULL,
 quantity INT NOT NULL,
 unit_price DECIMAL(12,2) NOT NULL,
 FOREIGN KEY (order_id) REFERENCES orders(order_id),
 FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Nimali Perera','Colombo'),(2,'Kasun Silva','Kandy'),(3,'Amaya Fernando','Galle');
INSERT INTO products VALUES
(101,'Laptop','Electronics',150000),(102,'Mouse','Accessories',2500),
(103,'Keyboard','Accessories',4500),(104,'Monitor','Electronics',45000);
INSERT INTO orders VALUES
(1001,1,'2026-01-05'),(1002,2,'2026-01-07'),(1003,3,'2026-01-10');
INSERT INTO order_items VALUES
(1,1001,101,1,150000),(2,1001,102,2,2500),(3,1002,103,1,4500),(4,1003,104,1,45000);

-- Orders with customer names
SELECT o.order_id,c.customer_name,o.order_date
FROM orders o JOIN customers c ON c.customer_id=o.customer_id;

-- Revenue by order
SELECT order_id,SUM(quantity*unit_price) AS revenue
FROM order_items GROUP BY order_id;

-- Revenue by product category
SELECT p.category,SUM(i.quantity*i.unit_price) AS revenue
FROM order_items i JOIN products p ON p.product_id=i.product_id
GROUP BY p.category ORDER BY revenue DESC;
