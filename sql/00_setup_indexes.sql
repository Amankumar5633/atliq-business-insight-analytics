CREATE DATABASE IF NOT EXISTS atliq_work;
CREATE INDEX idx_sales_keys ON gdb041.fact_sales_monthly (customer_code, product_code, date);
CREATE INDEX idx_post_keys  ON gdb056.post_invoice_deductions (customer_code, product_code, date);
CREATE INDEX idx_gp  ON gdb056.gross_price (product_code, fiscal_year);
CREATE INDEX idx_mc  ON gdb056.manufacturing_cost (product_code, cost_year);
CREATE INDEX idx_pre ON gdb056.pre_invoice_deductions (customer_code, fiscal_year);
CREATE INDEX idx_fr  ON gdb056.freight_cost (market, fiscal_year);