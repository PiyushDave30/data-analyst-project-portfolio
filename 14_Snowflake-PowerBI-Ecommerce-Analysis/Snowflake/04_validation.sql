USE ROLE SYSADMIN;
USE WAREHOUSE ECOM_WH;
USE SCHEMA ECOM_DB.SALES;

SELECT
  COUNT(*)                                   AS total_rows,
  COUNT(*) - COUNT(DISTINCT order_id)        AS duplicate_ids,
  COUNT_IF(order_id IS NULL
        OR order_date IS NULL
        OR customer_id IS NULL
        OR category IS NULL
        OR net_revenue IS NULL
        OR profit IS NULL)                   AS rows_with_nulls,
  SUM(quantity)                              AS total_qty,
  SUM(net_revenue)                           AS total_revenue,
  SUM(profit)                                AS total_profit,
  COUNT_IF(is_returned)                      AS returned_orders,
  MIN(order_date)                            AS first_date,
  MAX(order_date)                            AS last_date
FROM ORDERS;