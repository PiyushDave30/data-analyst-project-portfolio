# 📊 Power BI: telling the story

[← Project home](../readme.md) · [📄 Open the report as PDF](Ecommerce%20Analysis.pdf)

**Connection:** DirectQuery to the Snowflake view `V_SALES`.

## 🏠 Home
**Question:** Where do I start?

![🏠 Home](01_home.png)

## 📌 Executive summary
**Question:** How is the business doing?

![📌 Executive summary](02_executive.png)

## 💰 Revenue and profit
**Question:** What earns money, and where do discounts hurt?

![💰 Revenue and profit](03_revenue_profit.png)

## 👥 Customers
**Question:** Who buys again?

![👥 Customers](04_customer.png)

## 📦 Returns
**Question:** What comes back?

![📦 Returns](05_returns.png)

## 📢 Marketing and seasons
**Question:** Which channel and month do best?

![📢 Marketing and seasons](06_marketing.png)

## 💡 Key insights
**Question:** What should I remember?

![💡 Key insights](07_insights.png)

---

## 🧩 Data model
`V_SALES` (DirectQuery) is linked to a date table, with measures kept in their own table.

![Data model](data_model.png)

## 🔒 Row-level security
Each country role sees only its own rows, for example:

```dax
[COUNTRY] = "India"
```

Tested in Power BI Desktop. The India Manager view shows 214 orders and 42.26K revenue.

![RLS roles](rls_roles.png)

![RLS test](rls_testing.png)

## ☁️ Power BI Service
Published, refreshed daily, with a scorecard comparing profit margin (27.96%) to a sample target of 30%.

![Published report](pbi_service.png)

![Refresh](schedule_refresh.png)

![Scorecard](scorecard.png)
