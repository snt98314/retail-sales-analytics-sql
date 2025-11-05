USE retail_dw;

-- DimDate
INSERT INTO DimDate (date_id, full_date, year, month, month_name, quarter)
VALUES
(20251105, '2025-11-05', 2025, 11, 'November', 'Q4'),
(20251106, '2025-11-06', 2025, 11, 'November', 'Q4');

-- DimCustomer
INSERT INTO DimCustomer (customer_name, email, city, state, country, customer_segment)
VALUES
('Sneha Tiwari', 'sneha@example.com', 'Richardson', 'Texas', 'USA', 'Retail'),
('Ritik Jaiswal', 'ritik@example.com', 'Dallas', 'Texas', 'USA', 'Retail'),
('Aarav Patel', 'aarav@example.com', 'Houston', 'Texas', 'USA', 'Wholesale');

-- DimProduct
INSERT INTO DimProduct (product_name, category, brand, cost_price, sale_price)
VALUES
('Wireless Mouse', 'Electronics', 'Logi', 15.00, 29.99),
('Laptop Backpack', 'Accessories', 'TravelPro', 20.00, 45.00),
('Noise Cancelling Headphones', 'Electronics', 'Sony', 80.00, 129.99);

-- DimStore
INSERT INTO DimStore (store_name, city, state, country)
VALUES
('Richardson Flagship Store', 'Richardson', 'Texas', 'USA'),
('Downtown Dallas Store', 'Dallas', 'Texas', 'USA');

-- FactSales
INSERT INTO FactSales (
  date_id,
  customer_id,
  product_id,
  store_id,
  quantity_sold,
  sales_amount,
  cost_amount
)
VALUES
(20251105, 1, 1, 1, 2, 59.98, 30.00);
