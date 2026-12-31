# 🛒 E-commerce Sales Analysis | Snowflake + Power BI

## 1. 📝 Description
An end-to-end analytics project on **1,000 e-commerce orders** (January 2024 to December 2025). A CSV file is loaded and validated in **Snowflake**, analysed with **SQL**, and turned into a published **Power BI** report.

## 2. 🧰 Tools used
| Tool | Used for |
|---|---|
| **Snowflake (Snowsight)** | Storing, loading and checking data |
| **SQL** | Joins, CTEs, window functions, views |
| **Power BI Desktop** | Data model, DAX, dashboard, row-level security |
| **Power BI Service** | Publishing, scheduled refresh, scorecard |

## 3. 💡 The idea
A store owner has plenty of order data but no quick way to answer:
- What earns revenue, and what earns **profit**?
- Are discounts helping or hurting?
- Who buys again, and what gets returned?
- Which marketing channel and season work best?

## 4. 🪜 Steps followed
![Project architecture](architecture.png)

## 5. 🔨 What I did
1. Created an X-Small warehouse, database and schema
2. Loaded the CSV through a stage using `COPY INTO`
3. Checked rows, duplicate IDs, nulls in key columns and totals
4. Wrote SQL with joins, CTEs and window functions, and built 3 views
5. Connected Power BI with DirectQuery and created DAX measures
6. Added row-level security and tested it in Power BI Desktop
7. Published the report, set a daily refresh and added a scorecard

Details: [Snowflake work](Snowflake/readme.md) · [Power BI work](Power-Bi/readme.md) · [All screenshots](Screenshots/readme.md)

## 6. 🔍 Insights
| KPI | Revenue | Profit | Orders | Margin | Return rate |
|---|---|---|---|---|---|
| Value | 236.76K | 66.19K | 1,000 | 27.96% | 8.20% |

| Finding | Action |
|---|---|
| Electronics is **53%** of revenue but **31%** of profit | Review its pricing and costs |
| Discounts above **20%** make a net loss overall | Limit deep discounts |
| Repeat customers bring **95%** of revenue | Reward loyalty |
| Fashion has the highest return rate, **14.16%** | Find out why items come back |
| December is the top month | Plan stock and campaigns for Q4 |

## 7. 📊 Dashboard
### 7.1 Home
![Home](Screenshots/Power-Bi/01_home.png)

### 7.2 Executive summary
![Executive summary](Screenshots/Power-Bi/02_executive.png)

### 7.3 Revenue and profit
![Revenue and profit](Screenshots/Power-Bi/03_revenue_profit.png)

### 7.4 Customer analysis
![Customer analysis](Screenshots/Power-Bi/04_customer.png)

### 7.5 Returns
![Returns](Screenshots/Power-Bi/05_returns.png)

### 7.6 Marketing and seasonality
![Marketing and seasonality](Screenshots/Power-Bi/06_marketing.png)

### 7.7 Key insights
![Key insights](Screenshots/Power-Bi/07_insights.png)

---

## 👋 Author
**Piyush Dave**, Data Analyst
[GitHub](https://github.com/PiyushDave30) · [LinkedIn](https://linkedin.com/in/piyushdave30) · [Portfolio](https://piyushdave30.github.io)

*The source data file is not included in this repository.*
