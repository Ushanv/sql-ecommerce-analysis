CREATE DATABASE ecommerce;
USE ecommerce;

-- creating customer table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

-- creating products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price FLOAT
);

-- creating orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE,
    total_amount FLOAT
);

-- Inserying customer data
INSERT INTO customers VALUES
(1, 'Usha', 'Bangalore'),
(2, 'Rahul', 'Delhi'),
(3, 'Anjali', 'Mumbai');

-- Inserting products data
INSERT INTO products VALUES
(101, 'Laptop', 'Electronics', 50000),
(102, 'Phone', 'Electronics', 20000),
(103, 'Chair', 'Furniture', 5000);

-- Inserting orders data
INSERT INTO orders VALUES
(1, 1, 101, 1, '2024-01-10', 50000),
(2, 2, 102, 2, '2024-02-15', 40000),
(3, 3, 103, 3, '2024-03-20', 15000);