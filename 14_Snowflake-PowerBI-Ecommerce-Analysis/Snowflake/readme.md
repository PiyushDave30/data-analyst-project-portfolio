# ❄️ Snowflake: from CSV to report-ready views

## Scripts (run in order)
| File | What it does |
|---|---|
| `01_setup.sql` | X-Small warehouse with auto-suspend |
| `02_database.sql` | Database `ECOM_DB` and schema `SALES` |
| `03_table.sql` | Table, internal stage, `COPY INTO`, customer type |
| `04_validation.sql` | Data quality checks |
| `05_analysis.sql` | Monthly trend, running total, `LAG`, ranking |
| `06_views.sql` | Three views for reporting |
| `07_joins.sql` | Join with a subquery, table vs view check |

The source CSV is not included. The scripts show how a file with this structure was staged and loaded.

## 01. Setup and loading
Warehouse (compute) is kept separate from the database (storage). The CSV went into an internal stage, then into the `ORDERS` table with `COPY INTO`.

![Warehouse](../Screenshots/Snowflake/01_warehouse.png)


## 02. Database Creation
![Database and schema](../Screenshots/Snowflake/02_database.png)


## 03. Table Creation
![Table](../Screenshots/Snowflake/03_table_creation.png)


## 04. Data validation
1,000 rows, 0 duplicate order IDs, 0 nulls in key columns, revenue 236,764.29 and profit 66,190.66, matching the source file.

![Data validation](../Screenshots/Snowflake/04_data_validation.png)

## 05. Window functions and CTE
![Window functions](../Screenshots/Snowflake/05_window_fun_cte.png)

## 06. Views
`V_SALES` (report source), `V_MONTHLY_SALES`, `V_CATEGORY_PERFORMANCE`

![Views](../Screenshots/Snowflake/06_views.png)

## 07. Joins
Orders joined to a per-customer summary, to study customers with more than 3 orders.

![Joins](../Screenshots/Snowflake/07_joins.png)

## 💡 Good to know
- Primary and unique keys are not enforced on standard Snowflake tables, so duplicates were checked with SQL
- `CUSTOMER_TYPE` (Repeat or One-time) is filled in the table; `DISCOUNT_BUCKET` is calculated in `V_SALES`

[← Back to project home](../readme.md)
