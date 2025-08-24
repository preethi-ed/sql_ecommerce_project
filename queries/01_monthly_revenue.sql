-- Monthly revenue trend
WITH clean AS (
  SELECT
    InvoiceNo,
    StockCode,
    Quantity,
    UnitPrice,
    (Quantity * UnitPrice) AS line_amount,
    InvoiceDate::timestamp AS ts
  FROM orders_raw
  WHERE Quantity IS NOT NULL AND UnitPrice IS NOT NULL
)
SELECT
  DATE_TRUNC('month', ts) AS month,
  ROUND(SUM(line_amount), 2) AS revenue
FROM clean
GROUP BY 1
ORDER BY 1;