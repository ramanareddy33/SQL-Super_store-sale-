# SQL-Super_store-sale-
# Superstore Sales SQL Analytics Project

This project demonstrates a complete end‑to‑end **retail analytics workflow using pure SQL** on the Superstore dataset. The goal is to analyze sales trends, understand product performance, evaluate customer behavior, and generate business insights without using Python, Excel, Power BI, or Tableau.

---

## 📘 Project Overview
The Superstore dataset contains retail order information, including:
- Order dates, shipping dates, customer details
- Product categories and subcategories
- Regional information
- Sales amounts

Using SQL, this project answers key business questions such as:
- How do sales trend month-over-month?
- Which products are growing or declining the fastest?
- Which categories and regions perform the best?
- Who are the top customers?
- How does shipping mode impact sales?

---

## 🎯 Objectives
- Perform **time-series analysis** using SQL window functions
- Identify **fastest growing and declining products**
- Analyze **regional and category-level performance**
- Evaluate **customer buying behavior**
- Build a reusable set of SQL queries for retail analytics

---

## 🛠️ Tools & Technologies
- **MySQL** (Primary database)
- SQL Features Used:
  - CTEs (WITH clauses)
  - Window functions (LAG, RANK, etc.)
  - Aggregations (SUM, COUNT, AVG)
  - Date manipulation (DATE_FORMAT, STR_TO_DATE)
  - GROUP BY and HAVING clauses

---

## 📁 Project Structure
- `README.md` — Project documentation
- `queries/` — All SQL queries used in the project
- `data/` — Superstore CSV dataset (optional)
- `screenshots/` — Output screenshots (optional)

---

## 📈 Key Analyses Performed
- **Month‑over‑Month Sales Growth**
- **Top 10 Fastest Growing Products**
- **Products With Declining Sales Trends**
- **Regional Sales Breakdown**
- **Category/Subcategory Sales Performance**
- **Customer Spend & Order Frequency**
- **Shipping Mode Contribution**
- **State & City Level Sales**
- **Yearly Trends and Category Contribution**

---

## 🧠 Business Insights (Summary)
- Sales generally show seasonal trends, with visible month‑to‑month fluctuations.
- Technology and Office Supplies dominate total revenue.
- Certain furniture products show recurring sales decline, impacting overall profitability.
- Western and Eastern regions outperform others consistently.
- Customer purchases follow the Pareto principle—20% of customers contribute most revenue.
- Standard Class shipping accounts for the largest share of fulfilled orders.

---

## 🚀 Future Enhancements
- Add SQL-based **Customer Segmentation (RFM)**
- Create **stored procedures** for automated reports
- Build **views** for dashboards or BI integration
- Extend analysis to **profitability** once profit metrics are added

---

## ✔️ Conclusion
This project showcases real-world SQL analytics capabilities by analyzing a complete retail dataset using only SQL. It demonstrates strong query writing, business understanding, and analytical thinking—essential for data analyst and business intelligence roles.
