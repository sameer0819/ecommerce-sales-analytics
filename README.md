# 🛒 E-Commerce Sales Analytics: SQL + Excel Dashboard

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
![Excel](https://img.shields.io/badge/Excel-Power%20Pivot%20%7C%20DAX-217346?logo=microsoftexcel&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-success)

> An end-to-end analytics project: I designed a **12-table relational database in MySQL**, wrote **dozens of analytical queries** (CTEs, window functions, 2 views, 2 stored procedures, a trigger, RFM segmentation), and built an **interactive Excel dashboard** on a Power Pivot data model with DAX measures, slicers and a timeline.

![Dashboard Preview](images/dashboard.jpeg)

---

## 📌 Business Problem

An online retailer sells across 10 product categories, but leadership cannot easily answer:

- How much of the order value turns into **actual (delivered) revenue**?
- How much money is **leaking** through cancellations and returns, or is **stuck in the pipeline**?
- Is growth coming from **more orders** or **bigger baskets**?
- Which **categories, products, customers and payment methods** matter most?

This project answers those questions with SQL analysis and a self-service dashboard.

---

## 🧰 Tech Stack

| Layer | Tools |
|---|---|
| Database & analysis | MySQL 8 (joins, CTEs, window functions, views, stored procedures, triggers) |
| Data modelling | Excel Power Pivot (star-style model, relationships) |
| Calculations | DAX measures |
| Visualisation | Excel PivotCharts, slicers, timeline, linked KPI cards |

---

## 🗂️ Data Model

12 normalised tables: `customers`, `addresses`, `categories`, `suppliers`, `products`, `inventory`, `orders`, `orderitems`, `payments`, `shipments`, `productreviews`, `discounts`.

```mermaid
erDiagram
    CUSTOMERS ||--o{ ADDRESSES : has
    CUSTOMERS ||--o{ ORDERS : places
    CUSTOMERS ||--o{ PRODUCTREVIEWS : writes
    ORDERS ||--|{ ORDERITEMS : contains
    ORDERS ||--o{ PAYMENTS : "paid by"
    ORDERS ||--o{ SHIPMENTS : "shipped as"
    PRODUCTS ||--o{ ORDERITEMS : "sold in"
    PRODUCTS ||--o{ PRODUCTREVIEWS : receives
    PRODUCTS ||--o{ DISCOUNTS : has
    PRODUCTS ||--|| INVENTORY : stocked
    CATEGORIES ||--o{ PRODUCTS : groups
    SUPPLIERS ||--o{ PRODUCTS : supplies
```

> **Dataset note:** this is a sample dataset I designed myself (20 customers, 20 products, 110 orders, Jan–Jun 2026), built to practise realistic business scenarios. It is not real company data.

---

## 📊 Dashboard

**KPIs (delivered-order basis)**

| KPI | Value |
|---|---|
| Net Revenue (delivered) | ₹14,07,800 |
| Total Orders | 110 |
| Delivered Orders | 65 (59.1%) |
| Avg Order Value (delivered) | ₹21,658 |
| Cancellation Rate | 9.09% |
| Return Rate | 6.36% |
| Revenue at Risk (Pending + Shipped) | ₹4,61,300 |

**Interactive features**
- Slicers for **Category, Payment Mode, Order Status**, plus a **date timeline**
- KPI cards linked to live DAX measures, so they update with every filter
- 6 PivotCharts: top products, top customers, order status mix, monthly revenue, payment methods, revenue by category

---

## 🔍 Key Insights

1. **Only 59% of orders are delivered.** Of ₹20.5L gross order value, ₹14.1L is delivered revenue. About **₹4.6L (22%) is still in the pipeline** and ₹1.8L (9%) was lost to cancellations and returns.
2. **About 1 in 6 orders fails.** Cancellations (9.1%) plus returns (6.4%) hit 17 of 110 orders.
3. **Growth is volume-led.** Monthly orders grew from 13 in January to 23 in May, while average order value fell, so growth came from more, smaller orders.
4. **April–May drove ~40% of revenue** (₹5.57L). June fell **18%** versus May.
5. **Three categories generate ~50% of revenue:** Mobiles (₹2.93L), Books (₹2.11L) and Men's Fashion (₹1.94L). Groceries is the weakest (₹0.49L).
6. **UPI is the preferred payment method (33% of orders).** Cash on Delivery is only 11%.
7. **Revenue is concentrated.** The top 10 customers contribute about 70% of delivered revenue.

---

## ✅ Recommendations

- **Reduce failed orders:** analyse cancellation and return reasons, especially for high-value items, since each lost order averages roughly ₹10.8K.
- **Clear the Pending/Shipped backlog:** ₹4.6L of revenue depends on fulfilment speed.
- **Grow basket size:** bundle accessories with Mobiles and Laptops to reverse the falling order value.
- **Run a June recovery campaign** targeting the top customer segment, and protect high-value customers with loyalty offers.

---

## 💻 SQL Highlights

The full analysis is in [`sql/03_analysis_queries.sql`](sql/03_analysis_queries.sql). It covers:

- **Business KPIs:** revenue, AOV, return rate, customer count
- **Customer analytics:** lifetime value, repeat customers, RFM segmentation, registration-month cohorts
- **Product analytics:** top sellers, category revenue and profitability, market-basket (products bought together)
- **Operations:** payment success rate, courier performance, delivery days, low-stock alerts
- **Advanced SQL:** CTEs, `RANK() OVER()`, running totals, views, stored procedures, trigger

```sql
-- Monthly delivered revenue with running total (CTE + window function)
WITH monthly_sales AS (
    SELECT MONTH(OrderDate) AS month_no,
           SUM(OrderTotal)  AS revenue
    FROM Orders
    WHERE OrderStatus = 'Delivered'
    GROUP BY MONTH(OrderDate)
)
SELECT month_no,
       revenue,
       SUM(revenue) OVER (ORDER BY month_no) AS running_total
FROM monthly_sales;
```

```sql
-- Customer ranking by delivered spend
SELECT CONCAT(c.firstName, ' ', c.lastName) AS customer_name,
       SUM(o.OrderTotal)                    AS total_spend,
       RANK() OVER (ORDER BY SUM(o.OrderTotal) DESC) AS spend_rank
FROM Orders o
JOIN Customers c ON c.customerid = o.customerid
WHERE o.OrderStatus = 'Delivered'
GROUP BY c.customerid, customer_name;
```

---

## 📁 Repository Structure

```
ecommerce-sales-analytics/
├── AnalyticQuery.sql
│     
├── excel/
│   └── E_Commerce_Dashboard.xlsx  # Power Pivot model + dashboard
├── images/
│   └── dashboard.png
└── README.md
```

---

## ▶️ How to Run

1. **Database:** in MySQL 8, run `01_schema.sql`, then `02_sample_data.sql`, then `03_analysis_queries.sql`.
2. **Dashboard:** open `excel/E_Commerce_Dashboard.xlsx` in Excel 2016 or later (Windows, Power Pivot enabled). Use the slicers and timeline on the **Dashboard** sheet. The **Pivots** button opens the supporting pivot tables.

---

## 🚧 Limitations & Next Steps

- Small sample dataset (110 orders over six months), so findings illustrate the method rather than represent a real market.
- Planned: rebuild the dashboard in **Power BI**, repeat the analysis on a public dataset such as Olist (about 100K orders), and add Python (pandas) for churn and cohort retention analysis.

---

## 👤 Author

**[Mohammed Sameer]**,
🔗 [LinkedIn](https://www.linkedin.com/in/mohammed-sameer-136227300/) · 📧 md8630214@gmail.com
