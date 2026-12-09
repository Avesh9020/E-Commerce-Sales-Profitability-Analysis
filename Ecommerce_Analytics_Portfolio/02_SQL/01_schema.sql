CREATE DATABASE IF NOT EXISTS ecommerce_analytics;
USE ecommerce_analytics;
CREATE TABLE customers (customer_id VARCHAR(10) PRIMARY KEY, customer_name VARCHAR(50), segment VARCHAR(30), signup_date DATE, city VARCHAR(50), state VARCHAR(50));
CREATE TABLE products (product_id VARCHAR(10) PRIMARY KEY, product_name VARCHAR(50), category VARCHAR(30), unit_price DECIMAL(12,2), unit_cost DECIMAL(12,2));
CREATE TABLE regions (region_id VARCHAR(10) PRIMARY KEY, region_name VARCHAR(30), manager VARCHAR(50));
CREATE TABLE orders (order_id VARCHAR(10) PRIMARY KEY, customer_id VARCHAR(10), order_date DATE, region_id VARCHAR(10), order_status VARCHAR(20), FOREIGN KEY(customer_id) REFERENCES customers(customer_id), FOREIGN KEY(region_id) REFERENCES regions(region_id));
CREATE TABLE order_items (item_id VARCHAR(12) PRIMARY KEY, order_id VARCHAR(10), product_id VARCHAR(10), quantity INT, discount_rate DECIMAL(5,2), FOREIGN KEY(order_id) REFERENCES orders(order_id), FOREIGN KEY(product_id) REFERENCES products(product_id));
