CREATE OR REPLACE VIEW atliq_work.sales_margin AS
SELECT
    n.*,
    (n.post_invoice_pct IS NULL)                                AS post_missing,
    n.gross_sales * (1 - n.pre_invoice_discount_pct)            AS net_invoice_sales,
    n.gross_sales * (1 - n.pre_invoice_discount_pct)
                  * (1 - COALESCE(n.post_invoice_pct, 0))       AS net_sales,
    n.sold_quantity * n.manufacturing_cost                      AS mfg_cost_total,
    n.sold_quantity * n.manufacturing_cost
                    * (n.freight_pct + n.other_cost_pct)        AS freight_other_cost,
    n.sold_quantity * n.manufacturing_cost
                    * (1 + n.freight_pct + n.other_cost_pct)    AS total_cogs
FROM atliq_work.net_sales n;

CREATE OR REPLACE VIEW atliq_work.sales_margin_clean AS
SELECT * FROM atliq_work.sales_margin WHERE sold_quantity > 0;