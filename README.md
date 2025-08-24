# SQL E-commerce Analytics

**Goal:** Practice advanced SQL (joins, window functions, CTEs, optimization) on an e-commerce dataset and document insights.

## Checklist
- [ ] Load dataset into a SQL database (PostgreSQL/MySQL/SQLite)
- [ ] Create tables with correct datatypes and constraints
- [ ] Write 10+ analysis queries
- [ ] Create 2–3 indexes and compare EXPLAIN plans
- [ ] Save outputs/screenshots in `results/`
- [ ] Document key findings here

## Suggested Queries
- Monthly revenue trend
- Top 10 customers by spend
- Repeat-customer rate
- RFM segmentation (quantiles via window functions)
- Basket size distribution (avg items/order)
- Product return rate (if data available)
- Country-wise revenue share
- Cohort analysis: retention by first month
- Top 10 products by margin (if UnitPrice/Quantity allow)
- Hour-of-day / day-of-week sales trend

## Table Template (adjust to your CSV)
```sql
CREATE TABLE IF NOT EXISTS orders_raw (
  InvoiceNo      TEXT,
  StockCode      TEXT,
  Description    TEXT,
  Quantity       INTEGER,
  InvoiceDate    TIMESTAMP,
  UnitPrice      NUMERIC(10,2),
  CustomerID     TEXT,
  Country        TEXT
);
```

## Import (PostgreSQL example)
```sql
-- From psql, run:
\copy orders_raw FROM 'data/ecommerce.csv' CSV HEADER;
SELECT COUNT(*) FROM orders_raw;
```

## Index Suggestions
```sql
CREATE INDEX IF NOT EXISTS idx_orders_date ON orders_raw(InvoiceDate);
CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders_raw(CustomerID);
CREATE INDEX IF NOT EXISTS idx_orders_stock ON orders_raw(StockCode);
```

## Keep Notes
- Assumptions / data issues
- How indexes changed query plans
- Final insights to showcase in resume