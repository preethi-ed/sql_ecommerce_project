-- RFM segmentation (example)
WITH c AS (
  SELECT
    CustomerID,
    MAX(InvoiceDate::timestamp) AS last_purchase,
    COUNT(DISTINCT InvoiceNo) AS frequency,
    SUM(Quantity * UnitPrice) AS monetary
  FROM orders_raw
  WHERE CustomerID IS NOT NULL
  GROUP BY 1
),
ranked AS (
  SELECT
    CustomerID,
    EXTRACT(DAY FROM (CURRENT_DATE - last_purchase)) AS recency_days,
    frequency,
    monetary,
    NTILE(5) OVER (ORDER BY EXTRACT(DAY FROM (CURRENT_DATE - last_purchase)) DESC) AS r_score,
    NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
    NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
  FROM c
)
SELECT
  CustomerID,
  recency_days, frequency, ROUND(monetary,2) AS monetary,
  r_score, f_score, m_score,
  (r_score + f_score + m_score) AS rfm_total
FROM ranked
ORDER BY rfm_total DESC;