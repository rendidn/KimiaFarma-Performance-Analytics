CREATE OR REPLACE TABLE `directed-asset-479602-t6.dataset.kf_analisa_final` AS
SELECT
  t.transaction_id,
  PARSE_DATE('%m/%d/%Y', t.date) AS date,

  t.branch_id,
  c.branch_name,
  c.kota,
  c.provinsi,
  c.rating AS rating_cabang,

  t.customer_id,
  p.customer_name,

  t.product_id,
  pr.product_name,
  t.actual_price,
  t.discount_percentage,

  CASE
    WHEN t.actual_price <= 50000 THEN 0.10
    WHEN t.actual_price <= 100000 THEN 0.15
    WHEN t.actual_price <= 300000 THEN 0.20
    WHEN t.actual_price <= 500000 THEN 0.25
    ELSE 0.30
  END AS persentase_gross_laba,

  (t.actual_price * (1 - t.discount_percentage)) AS nett_sales,

  (t.actual_price * (1 - t.discount_percentage)) *
  CASE
    WHEN t.actual_price <= 50000 THEN 0.10
    WHEN t.actual_price <= 100000 THEN 0.15
    WHEN t.actual_price <= 300000 THEN 0.20
    WHEN t.actual_price <= 500000 THEN 0.25
    ELSE 0.30
  END AS nett_profit,

  t.rating_transaksi

FROM `directed-asset-479602-t6.dataset.kf_final_transaction` t
LEFT JOIN `directed-asset-479602-t6.dataset.kf_kantor_cabang` c
  ON t.branch_id = c.branch_id
LEFT JOIN `directed-asset-479602-t6.dataset.kf_pelanggan` p
  ON t.customer_id = p.customer_id
LEFT JOIN `directed-asset-479602-t6.dataset.kf_product` pr
  ON t.product_id = pr.product_id;
