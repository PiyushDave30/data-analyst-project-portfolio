
# ❄️ Snowflake: making the data ready

[← Project home](../readme.md)

**Goal:** turn one CSV file into checked, report-ready data.

`CSV → Stage → Table → Checks → Analysis → Views`

## 📜 Scripts, in order
| File | Purpose |
|---|---|
| `01_setup.sql` | Warehouse |
| `02_database.sql` | Database and schema |
| `03_table.sql` | Table, stage, load, customer type |
| `04_validation.sql` | Data checks |
| `05_analysis.sql` | Trends and ranking |
| `06_views.sql` | Reporting views |
| `07_joins.sql` | Joins |

## 🔎 Example: finding loyal buyers
Which segments do customers with more than 3 orders belong to?

```sql
SELECT O.CUSTOMER_SEGMENT,
       COUNT(*) AS TOTAL_ORDERS,
       SUM(O.NET_REVENUE) AS TOTAL_REVENUE
FROM ORDERS O
JOIN (
    SELECT CUSTOMER_ID, COUNT(*) AS ORDER_COUNT
    FROM ORDERS
    GROUP BY CUSTOMER_ID
) C
ON O.CUSTOMER_ID = C.CUSTOMER_ID
WHERE C.ORDER_COUNT > 3
GROUP BY O.CUSTOMER_SEGMENT;
```

![Join result](../Screenshots/Snowflake/07_joins.png)

**Result:** Consumer leads with **389** orders from these customers.

## ✅ Data checks
1,000 rows, 0 duplicate order IDs, 0 nulls in key columns, revenue 236,764.29, profit 66,190.66.

![Validation](../Screenshots/Snowflake/04_data_validation.png)

## 📈 Analysis
![Window functions](../Screenshots/Snowflake/05_window_fun_cte.png)

## 👁️ Views
| View | Gives |
|---|---|
| `V_SALES` | All orders plus discount bucket, used by Power BI |
| `V_MONTHLY_SALES` | Orders, revenue and profit by month |
| `V_CATEGORY_PERFORMANCE` | Revenue, profit and returns by category |

![Views](../Screenshots/Snowflake/06_views.png)
