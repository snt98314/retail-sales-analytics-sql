CREATE DATABASE IF NOT EXISTS retail_dw;
USE retail_dw;

-- DimDate
CREATE TABLE IF NOT EXISTS DimDate (
  date_id INT PRIMARY KEY,
  full_date DATE NOT NULL,
  year INT,
  month INT,
  month_name VARCHAR(20),
  quarter VARCHAR(2)
);

-- DimCustomer
CREATE TABLE IF NOT EXISTS DimCustomer (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_name VARCHAR(150),
  email VARCHAR(150),
  city VARCHAR(100),
  state VARCHAR(100),
  country VARCHAR(100),
  customer_segment ENUM ('Retail' ,'Wholesale' ,'VIP')
);

-- DimProduct
CREATE TABLE IF NOT EXISTS DimProduct (
  product_id INT AUTO_INCREMENT PRIMARY KEY,
  product_name VARCHAR(150),
  category VARCHAR(100),
  brand VARCHAR(100),
  cost_price DECIMAL(10,2),
  sale_price DECIMAL(10,2)
);

-- DimStore
CREATE TABLE IF NOT EXISTS DimStore (
  store_id INT AUTO_INCREMENT PRIMARY KEY,
  store_name VARCHAR(100),
  city VARCHAR(100),
  state VARCHAR(100),
  country VARCHAR(100)
);

-- FactSales
CREATE TABLE IF NOT EXISTS FactSales (
  sale_id INT AUTO_INCREMENT PRIMARY KEY,
  date_id INT,
  customer_id INT,
  product_id INT,
  store_id INT,
  quantity_sold DECIMAL(10,2),
  sales_amount DECIMAL(10,2),
  cost_amount DECIMAL(10,2)
);
