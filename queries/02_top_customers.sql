-- Top 10 customers by spending
WITH clean AS (
  SELECT
    CustomerID,
    (Quantity * UnitPrice) AS line_amount
  FROM orders_raw
  WHERE CustomerID IS NOT NULL
)
SELECT
  CustomerID,
  ROUND(SUM(line_amount), 2) AS total_spend
FROM clean
GROUP BY 1
ORDER BY total_spend DESC
LIMIT 10;