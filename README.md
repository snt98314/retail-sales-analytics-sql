# Retail Sales & Profit Analytics (SQL)

This project is a SQL-only star schema for a retail analytics use case. It includes:

- 4 dimension tables: DimDate, DimCustomer, DimProduct, DimStore
- 1 fact table: FactSales
- Foreign keys to maintain referential integrity
- Sample data for testing joins
- Example analytical query

## How to run
1. Run `01_schema.sql`
2. Run `02_constraints.sql`
3. Run `03_sample_data.sql`
4. Run `04_queries.sql` to see the final joined result
