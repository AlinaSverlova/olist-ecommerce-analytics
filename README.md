# Olist E-Commerce Analytics
Work in progress. Portfolio project using SQL (PostgreSQL), Python, and Power BI.
## Data Quality & EDA
- **Order statuses (`sql/01_eda_order_statuses.sql`):** 99,441 total orders; `delivered` accounts for 96,478 orders (~97.0%), `shipped` — 1,107, `canceled` — 625, `unavailable` — 609; no `NULL` values in `order_status`.
- **Orders integrity & date range (`sql/02_eda_orders_integrity.sql`):** 99,441 total rows matching 99,441 unique `order_id` values (no duplicates); 0 `NULL` values in `order_purchase_timestamp`; dataset spans from `2016-09-04` to `2018-10-17`.
- - **Monthly order volume & completeness (`sql/03_eda_monthly_orders.sql`):** 25 active month buckets summing to 99,441 orders, with severe edge/gap anomalies: `2016-09` (4), `2016-10` (324), missing `2016-11`, `2016-12` (1), `2018-09` (16), and `2018-10` (4); peak volume occurs in `2017-11` (7,544 orders).
