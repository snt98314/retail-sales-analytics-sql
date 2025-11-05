USE retail_dw;

ALTER TABLE FactSales
  ADD CONSTRAINT FK_Fact_Date
  FOREIGN KEY (date_id) REFERENCES DimDate(date_id);

ALTER TABLE FactSales
  ADD CONSTRAINT FK_Fact_Customer
  FOREIGN KEY (customer_id) REFERENCES DimCustomer(customer_id);

ALTER TABLE FactSales
  ADD CONSTRAINT FK_Fact_Product
  FOREIGN KEY (product_id) REFERENCES DimProduct(product_id);

ALTER TABLE FactSales
  ADD CONSTRAINT FK_Fact_Store
  FOREIGN KEY (store_id) REFERENCES DimStore(store_id);
