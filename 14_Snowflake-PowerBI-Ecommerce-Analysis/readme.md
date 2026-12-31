<div align="center">

# 🛒 E-commerce Sales Analysis
### From a plain CSV file to a secure, published dashboard
**Snowflake · SQL · Power BI · DAX**

**[💡 Answers](#-the-answers-in-one-minute) · [🪜 Steps](#-step-by-step-with-proof) · [📊 Dashboard](#-tour-of-the-dashboard) · [📖 Words](#-words-used-here)**

</div>

---

## 👀 What is this project?
An online store has **1,000 orders** from January 2024 to December 2025. A spreadsheet of orders cannot quickly tell a manager what is working and what is losing money.

So I stored the data in **Snowflake** (a cloud database for analysis) and built a **Power BI** report on top of it.

![Executive summary](Screenshots/Power-Bi/02_executive.png)

## 💡 The answers in one minute
| Question | Answer |
|---|---|
| Does the top seller earn the most? | Electronics is **53%** of revenue but only **31%** of profit |
| Are big discounts worth it? | Orders discounted above **20%** lose money overall |
| Who matters most? | Repeat customers bring **95%** of revenue |
| What gets returned? | Fashion most often, at **14.16%** |
| When do people buy? | Weekend daily revenue is about **21% higher** than weekdays |

**Totals:** Revenue **236.76K** · Profit **66.19K** · Margin **27.96%** · Return rate **8.20%**

**Suggested actions:** review discounts above 20%, find out why Fashion is returned, reward repeat customers and plan stock for Q4.

---

## 🗺️ The whole journey in one picture
![Project architecture](architecture.png)

---

## 🪜 Step by step, with proof
### Step 1: Create the workspace
**What I did:** Made a small warehouse, a database and a schema in Snowflake.

**Why:** The warehouse does the work, the database and schema keep data organised.

![Warehouse](Screenshots/Snowflake/01_warehouse.png)
---

![Database and schema](Screenshots/Snowflake/02_database.png)
---

### Step 2: Load the data
**What I did:** Uploaded the CSV to a stage and copied it into a table.

**Why:** A stage is a waiting area for files before they enter a table.

![Table with loaded data](Screenshots/Snowflake/03_table_creation.png)
---

### Step 3: Check the data
**What I did:** Compared rows, duplicates, nulls and totals with the source file.

**Why:** A good-looking chart on wrong data is still wrong.

![Validation result](Screenshots/Snowflake/04_data_validation.png)
---

### Step 4: Ask questions with SQL
**What I did:** Used CTEs, window functions and joins.

**Why:** To see trends over time and compare groups of customers.

![Window functions and CTE](Screenshots/Snowflake/05_window_fun_cte.png)
---

![Join result](Screenshots/Snowflake/07_joins.png)
---

### Step 5: Create views
**What I did:** Saved three queries as views.

**Why:** Reports can reuse the same logic in one place.

![Views](Screenshots/Snowflake/06_views.png)
---

### Step 6: Connect Power BI
**What I did:** Connected with DirectQuery and built a data model with DAX measures.

**Why:** Visuals query Snowflake instead of holding a copy of the orders.

![Data model](Screenshots/Power-Bi/data_model.png)
---

### Step 7: Control who sees what
**What I did:** Created row-level security roles by country and tested them in Power BI Desktop.

**Why:** A country manager should see only that country.

![Security roles](Screenshots/Power-Bi/rls_roles.png)
---
![India Manager view](Screenshots/Power-Bi/rls_testing.png)
---

### Step 8: Publish and monitor
**What I did:** Published to Power BI Service, set a daily refresh and added a scorecard.

**Why:** So the report is online and the profit margin is tracked against a 30% sample target.

![Published report](Screenshots/Power-Bi/pbi_service.png)
---

![Scheduled refresh](Screenshots/Power-Bi/schedule_refresh.png)
---

![Scorecard](Screenshots/Power-Bi/scorecard.png)

---

## 📊 Tour of the dashboard
Click a page to open it.

<details>
<summary><b>Home</b>: Where do I start?</summary>
<br>

![Home](Screenshots/Power-Bi/01_Home.png)

</details>

<details>
<summary><b>Executive summary</b>: How is the business doing?</summary>
<br>

![Executive summary](Screenshots/Power-Bi/02_executive.png)

</details>

<details>
<summary><b>Revenue and profit</b>: What earns money?</summary>
<br>

![Revenue and profit](Screenshots/Power-Bi/03_revenue_profit.png)

</details>

<details>
<summary><b>Customers</b>: Who buys again?</summary>
<br>

![Customers](Screenshots/Power-Bi/04_customer.png)

</details>

<details>
<summary><b>Returns</b>: What comes back?</summary>
<br>

![Returns](Screenshots/Power-Bi/05_returns.png)

</details>

<details>
<summary><b>Marketing and seasons</b>: Which channel and month do best?</summary>
<br>

![Marketing and seasons](Screenshots/Power-Bi/06_marketing.png)

</details>

<details>
<summary><b>Key insights</b>: What should I remember?</summary>
<br>

![Key insights](Screenshots/Power-Bi/07_insights.png)

</details>

---

## 📖 Words used here
| Word | Simple meaning |
|---|---|
| **Warehouse** | The compute power that runs queries in Snowflake |
| **Stage** | A place where files wait before loading |
| **View** | A saved query that works like a table |
| **CTE** | A temporary named result inside a query |
| **Window function** | A calculation across rows without merging them |
| **DirectQuery** | Power BI reads from the source when it needs data |
| **DAX** | The formula language of Power BI |
| **Row-level security** | Each role sees only its allowed rows |

## 📁 Where to find things
| Folder | Contents |
|---|---|
| [`Snowflake/`](Snowflake/readme.md) | SQL scripts |
| [`Power-Bi/`](Power-Bi/readme.md) | Report PDF |
| `Screenshots/` | All images |

The source data file is not included.

---

## 👋 About me
**Piyush Dave**, Data Analyst
[GitHub](https://github.com/PiyushDave30) · [LinkedIn](https://linkedin.com/in/piyushdave30) · [Portfolio](https://piyushdave30.github.io)
