CREATE DATABASE retail_sales;
USE retail_sales;
SHOW TABLES;

-- integrity
DESCRIBE customers;
DESCRIBE orders;
DESCRIBE order_items;
DESCRIBE products;
DESCRIBE staffs;
DESCRIBE stores;
DESCRIBE stocks;
DESCRIBE brands;
DESCRIBE categories;
SELECT o.customer_id
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
SELECT oi.product_id
FROM order_items oi
LEFT JOIN products p ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;
SELECT o.staff_id
FROM orders o
LEFT JOIN staffs s ON o.staff_id = s.staff_id
WHERE s.staff_id IS NULL;


