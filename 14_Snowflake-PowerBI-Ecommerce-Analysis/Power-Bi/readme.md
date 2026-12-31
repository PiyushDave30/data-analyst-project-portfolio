# 📊 Power BI: the dashboard

**Report:** [View the PDF](Ecommerce%20Analysis.pdf)

![Home](../Screenshots/Power-Bi/01_home.png)

## 1. Executive overview
How is the business doing overall?

![Executive overview](../Screenshots/Power-Bi/02_executive.png)

## 2. Revenue and profit
Which categories earn, and where do discounts hurt? A field parameter switches between revenue and profit.

![Revenue and profit](../Screenshots/Power-Bi/03_revenue_profit.png)

## 3. Customers
Who buys again? **95.22%** of revenue comes from repeat customers.

![Customers](../Screenshots/Power-Bi/04_customer.png)

## 4. Returns
Returns cost **18.37K** revenue and **5.12K** profit (7.7% of total profit).

![Returns](../Screenshots/Power-Bi/05_returns.png)

## 5. Marketing and seasonality
Weekdays bring more total revenue, but the daily average is about **21% higher on weekends**. December is the top month.

![Marketing](../Screenshots/Power-Bi/06_marketing.png)

## 6. Key insights
![Key insights](../Screenshots/Power-Bi/07_insights.png)

## ⚙️ Behind the dashboard
- **DirectQuery** on the Snowflake view `V_SALES`, with a Power BI date table
- **DAX** measures for revenue, profit, margin, returns and customer KPIs

![Data model](../Screenshots/Power-Bi/data_model.png)

### 🔒 Row-level security
Country-based roles, tested in Power BI Desktop. Below: the India Manager view.

![RLS test](../Screenshots/Power-Bi/rls_testing.png)

![RLS roles](../Screenshots/Power-Bi/rls_roles.png)

### ☁️ Power BI Service
Published report, daily scheduled refresh, and a scorecard tracking profit margin against a sample target of 30%.

![Published report](../Screenshots/Power-Bi/pbi_service.png)
![Scheduled refresh](../Screenshots/Power-Bi/schedule_refresh.png)
![Scorecard](../Screenshots/Power-Bi/scorecard.png)

[← Back to project home](../readme.md)
