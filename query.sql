USE retail_sales;
SELECT 
    s.store_name,
    s.state AS region,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_sales
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN stores s ON o.store_id = s.store_id
GROUP BY s.store_name, s.state
ORDER BY total_sales DESC;
SELECT 
    p.product_name,
    b.brand_name,
    c.category_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_sales,
    st.quantity AS current_stock
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN brands b ON p.brand_id = b.brand_id
JOIN categories c ON p.category_id = c.category_id
JOIN stocks st ON p.product_id = st.product_id
GROUP BY p.product_name, b.brand_name, c.category_name, st.quantity
ORDER BY total_sales DESC;
SELECT 
    CONCAT(st.first_name, ' ', st.last_name) AS staff_name,
    s.store_name,
    COUNT(DISTINCT o.order_id) AS total_orders_handled,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_sales_generated
FROM staffs st
JOIN orders o ON st.staff_id = o.staff_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN stores s ON st.store_id = s.store_id
GROUP BY st.first_name, st.last_name, s.store_name
ORDER BY total_sales_generated DESC;
SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(AVG(oi.quantity * oi.list_price * (1 - oi.discount)), 2) AS avg_order_value,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.first_name, c.last_name
ORDER BY total_spent DESC;
SELECT 
    DATE(o.order_date) AS order_date,
    SUM(oi.quantity * oi.list_price) AS gross_revenue,
    SUM(oi.quantity * oi.list_price * oi.discount) AS total_discount,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS net_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY DATE(o.order_date)
ORDER BY order_date;