CREATE DATABASE Grocery_DB;

USE Grocery_DB;


CREATE TABLE IF NOT EXISTS Supplier(
             sup_id TINYINT PRIMARY KEY,
             sup_name VARCHAR(255),
             address TEXT
             );
			
CREATE TABLE IF NOT EXISTS categories( cat_id TINYINT PRIMARY KEY,
                                        cat_name VARCHAR(255)
                                        );
                                        
CREATE TABLE IF NOT EXISTS employees( emp_id TINYINT PRIMARY KEY,
                                       emp_name VARCHAR(255),
                                       hire_date VARCHAR(255)
                                       );
                                       
CREATE TABLE IF NOT EXISTS customers( cust_id SMALLINT PRIMARY KEY,
									   cust_name VARCHAR(255),
                                       address TEXT
                                       );
									
CREATE TABLE IF NOT EXISTS products( prod_id TINYINT PRIMARY KEY,
									prod_name VARCHAR(255),
                                    sup_id TINYINT,
                                    cat_id TINYINT,
                                    price DECIMAL(10,2),
                                    FOREIGN KEY (sup_id) REFERENCES supplier(sup_id)
                                    ON UPDATE CASCADE ON DELETE CASCADE,
                                    FOREIGN KEY(cat_id) REFERENCES categories(cat_id)
                                     ON UPDATE CASCADE ON DELETE CASCADE
                                    );
                                    
CREATE TABLE IF NOT EXISTS orders( ord_id SMALLINT PRIMARY KEY,
                                                   cust_id SMALLINT,
                                                   emp_id TINYINT,
                                                   order_date VARCHAR(255),
                                                   FOREIGN KEY (cust_id) REFERENCES customers(cust_id)
                                                   ON UPDATE CASCADE ON DELETE CASCADE,
                                                   FOREIGN KEY(emp_id) REFERENCES employees(emp_id)
                                                   ON UPDATE CASCADE ON DELETE CASCADE
                                                   );
                                                   
CREATE TABLE IF NOT EXISTS order_details ( ord_detID SMALLINT AUTO_INCREMENT PRIMARY KEY,
                                            ord_id SMALLINT,
                                            prod_id TINYINT,
                                            quantity TINYINT,
                                            each_price DECIMAL(10,2),
                                            total_price DECIMAL(10,2),
                                            FOREIGN KEY (ord_id) REFERENCES orders(ord_id)
                                               ON UPDATE CASCADE ON DELETE CASCADE,
											FOREIGN KEY (prod_id) REFERENCES products(prod_id)
                                              ON UPDATE CASCADE ON DELETE CASCADE
                                              );
                                              
SHOW TABLES;
SELECT *FROM  ORDER_DETAILS;
SELECT * FROM orders;
SELECT * FROM products;
SELECT * FROM employees;
SELECT * FROM categories;
SELECT * FROM customers;
SELECT * FROM supplier;

#PART-01 CUSTOMER INSIGHTS
#To find How many unique customers have placed orders?
SELECT COUNT(DISTINCT cust_id) AS unique_customers FROM Orders;

#To find the customers placed highest no.of orders
SELECT
    c.cust_id,
    c.cust_name,
    COUNT(o.ord_id) AS total_orders,
    RANK() OVER (
        ORDER BY COUNT(o.ord_id) DESC
    ) AS customer_rank
FROM customers c
JOIN orders o
    ON c.cust_id = o.cust_id
GROUP BY c.cust_id, c.cust_name
ORDER BY customer_rank;

#To find the average purchase and total value per customer

SELECT 
    c.cust_id,
    c.cust_name,
    SUM(od.total_price) AS total_purchase,
    SUM(od.total_price) / COUNT(DISTINCT o.ord_id) AS average_purchase
FROM customers c
JOIN orders o ON c.cust_id = o.cust_id
JOIN order_details od ON o.ord_id = od.ord_id
GROUP BY c.cust_id, c.cust_name;

#Top 5 Customers by total Amount
SELECT 
    c.cust_name, SUM(od.total_price) AS total_purchase
FROM
    customers c
        JOIN
    orders o ON c.cust_id = o.cust_id
        JOIN
    order_details od ON o.ord_id = od.ord_id
GROUP BY c.cust_name
ORDER BY total_purchase DESC
LIMIT 5;


#PRODUCT PERFORMNACE

#NO.OF Products in each category
SELECT 
    c.cat_name, COUNT(p.prod_id) AS total_products
FROM
    categories c
        JOIN
    products p ON c.cat_id = p.cat_id
GROUP BY c.cat_name;

#Average price of Products by Category
SELECT 
    c.cat_name, AVG(p.price) AS average_price
FROM
    categories c
        JOIN
    products p ON c.cat_id = p.cat_id
GROUP BY c.cat_name;

#Highest total sales by quantity of products
SELECT 
    p.prod_name, SUM(od.quantity) AS total_quantity
FROM
    products p
        JOIN
    order_details od ON p.prod_id = od.prod_id
GROUP BY p.prod_name
ORDER BY total_quantity DESC;

#Total revenue by each product
SELECT 
    p.prod_name, SUM(od.total_price) AS total_revenue
FROM
    products p
        JOIN
    order_details od ON p.prod_id = od.prod_id
GROUP BY p.prod_name
ORDER BY total_revenue DESC;

#Product sales vary by category and supplier
SELECT 
    c.cat_name,
    s.sup_name,
    SUM(od.quantity) AS quantity_sold,
    SUM(od.total_price) AS revenue
FROM
    categories c
        JOIN
    products p ON c.cat_id = p.cat_id
        JOIN
    supplier s ON p.sup_id = s.sup_id
        JOIN
    order_details od ON p.prod_id = od.prod_id
GROUP BY c.cat_name , s.sup_name;

#SALES AND ORDER TRENDS

#No.of orders placed in total
SELECT COUNT(*) as Total_orders FROM orders;

# Average value per order
SELECT AVG(order_total) AS average_order_value
FROM (
    SELECT
        ord_id,
        SUM(total_price) AS order_total
    FROM order_details
    GROUP BY ord_id
) AS orders;

#Which Dates were most orders placed
SELECT 
    order_date, COUNT(*) AS total_orders
FROM
    orders
GROUP BY order_date
ORDER BY total_orders DESC;

#Monthly Trends in order and volume
CREATE VIEW monthly_sales AS
SELECT
    MONTH(STR_TO_DATE(o.order_date, '%m/%d/%Y')) AS month,
    COUNT(DISTINCT o.ord_id) AS total_orders,
    SUM(od.total_price) AS total_revenue
FROM orders o
JOIN order_details od
    ON o.ord_id = od.ord_id
GROUP BY month;
SELECT * FROM monthly_sales;

#No.of order patterns across weekend and weekdays
SELECT 
    CASE
        WHEN DAYOFWEEK(STR_TO_DATE(order_date,'%m/%d/%Y')) IN  (1,7) THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(*) AS total_orders
FROM
    orders
GROUP BY day_type;

#SUPPLIER CONTRIBUTION

#no.of suppliers
SELECT COUNT(*) AS total_suppliers FROM supplier;

# Supplier with most product provides
SELECT 
    s.sup_name, COUNT(p.prod_id) AS total_products
FROM
    supplier s
        JOIN
    products p ON s.sup_id = p.sup_id
GROUP BY s.sup_name
ORDER BY total_products DESC;

# AVG price of products from each supplier
SELECT 
    s.sup_name, AVG(p.price) AS average_price
FROM
    supplier s
        JOIN
    products p ON s.sup_id = p.sup_id
GROUP BY s.sup_name;

#Contribution by suppliers the most total product sales by revenue
SELECT
    s.sup_id,
    s.sup_name,
    supplier_sales.total_revenue
FROM supplier s
JOIN (
    SELECT
        p.sup_id,
        SUM(od.total_price) AS total_revenue
    FROM products p
    JOIN order_details od
        ON p.prod_id = od.prod_id
    GROUP BY p.sup_id
) AS supplier_sales
    ON s.sup_id = supplier_sales.sup_id
ORDER BY supplier_sales.total_revenue DESC;

# EMPLOYEES PERFORMNACE

# Employees have processes orders
SELECT COUNT(DISTINCT emp_id) AS employees_with_orders FROM orders;

#Employees handled most orders
SELECT 
    e.emp_name, COUNT(o.ord_id) AS total_orders
FROM
    employees e
        JOIN
    orders o ON e.emp_id = o.emp_id
GROUP BY e.emp_name
ORDER BY total_orders DESC;

#Total sales value processed by each employee
WITH employee_sales AS (
    SELECT
        o.emp_id,
        SUM(od.total_price) AS total_sales
    FROM orders o
    JOIN order_details od
        ON o.ord_id = od.ord_id
    GROUP BY o.emp_id
)
SELECT
    e.emp_id,
    e.emp_name,
    es.total_sales
FROM employees e
JOIN employee_sales es
    ON e.emp_id = es.emp_id;

#AVG order value handled per employee
SELECT 
    e.emp_name, AVG(order_total) AS average_order_value
FROM
    employees e
        JOIN
    orders o ON e.emp_id = o.emp_id
        JOIN
    (SELECT 
        ord_id, SUM(total_price) AS order_total
    FROM
        order_details
    GROUP BY ord_id) AS order_values ON o.ord_id = order_values.ord_id
GROUP BY e.emp_name;

#ORDER DETAILS DEEP DIVE

#Relationship between Quantity ordered and total price
SELECT 
    quantity, SUM(total_price) AS total_sales
FROM
    order_details
GROUP BY quantity
ORDER BY quantity;

# AVG QUNATITY ORDERED PER PRODUCT
SELECT
    p.prod_id,
    p.prod_name,
    pt.average_quantity
FROM products p
JOIN (
    SELECT
        prod_id,
        AVG(quantity) AS average_quantity
    FROM order_details
    GROUP BY prod_id
) AS pt
    ON p.prod_id = pt.prod_id;

# Unit price vary across products and orders
SELECT
    p.prod_name,
    MIN(od.each_price) AS minimum_price,
    MAX(od.each_price) AS maximum_price,
    AVG(od.each_price) AS average_price
FROM products p
JOIN order_details od ON p.prod_id = od.prod_id
GROUP BY p.prod_name;


SELECT * FROM ORDER_DETAILS;
