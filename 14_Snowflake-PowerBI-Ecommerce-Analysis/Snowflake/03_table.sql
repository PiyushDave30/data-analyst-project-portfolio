USE ROLE SYSADMIN;
USE WAREHOUSE ECOM_WH;
USE SCHEMA ECOM_DB.SALES;

CREATE OR REPLACE TABLE ORDERS (
  order_id          VARCHAR,
  order_date        DATE,
  customer_id       VARCHAR,
  customer_segment  VARCHAR,
  product_id        VARCHAR,
  category          VARCHAR,
  sub_category      VARCHAR,
  quantity          INTEGER,
  unit_price        NUMBER(10,2),
  unit_cost         NUMBER(10,2),
  discount_pct      NUMBER(4,2),
  gross_amount      NUMBER(12,2),
  discount_amount   NUMBER(12,2),
  net_revenue       NUMBER(12,2),
  profit            NUMBER(12,2),
  payment_method    VARCHAR,
  marketing_channel VARCHAR,
  shipping_mode     VARCHAR,
  shipping_cost     NUMBER(10,2),
  delivery_days     INTEGER,
  country           VARCHAR,
  region            VARCHAR,
  city              VARCHAR,
  is_returned       BOOLEAN
);

CREATE STAGE IF NOT EXISTS ECOM_STAGE;

LIST @ECOM_DB.SALES.ECOM_STAGE;

COPY INTO ECOM_DB.SALES.ORDERS
FROM @ECOM_DB.SALES.ECOM_STAGE/ecommerce.csv
FILE_FORMAT = (
  TYPE = CSV
  SKIP_HEADER = 1
  FIELD_OPTIONALLY_ENCLOSED_BY = '"'
  DATE_FORMAT = 'DD-MM-YYYY'
)
ON_ERROR = 'ABORT_STATEMENT';

ALTER TABLE ORDERS ADD COLUMN CUSTOMER_TYPE VARCHAR;

USE ROLE SYSADMIN;
USE WAREHOUSE ECOM_WH;
USE SCHEMA ECOM_DB.SALES;

UPDATE ORDERS
SET CUSTOMER_TYPE = 'ONE-TIME';

UPDATE ORDERS
SET CUSTOMER_TYPE = 'REPEAT'
WHERE CUSTOMER_ID IN (
    SELECT CUSTOMER_ID
    FROM ORDERS
    GROUP BY CUSTOMER_ID
    HAVING COUNT(*) > 1
);

SELECT * FROM ORDERS;

