USE retail_dw;

SELECT
  fs.sale_id,
  dd.full_date,
  dc.customer_name,
  dp.product_name,
  ds.store_name,
  fs.quantity_sold,
  fs.sales_amount
FROM FactSales fs
JOIN DimDate dd     ON fs.date_id = dd.date_id
JOIN DimCustomer dc ON fs.customer_id = dc.customer_id
JOIN DimProduct dp  ON fs.product_id = dp.product_id
JOIN DimStore ds    ON fs.store_id = ds.store_id;
