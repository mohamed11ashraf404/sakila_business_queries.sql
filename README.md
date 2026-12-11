# 🎬 Sakila DVD Rental Store — SQL Business & Revenue Analysis

**Author:** Mohamed Ashraf  
**Role:** Data Analyst  
**Tools:** SQL (MySQL), Relational Database Modeling, Exploratory Data Analysis

---

## 📌 Project Overview
An end-to-end SQL data analysis project exploring the **Sakila DVD Rental relational database** (16 normalized tables covering films, actors, customers, inventory, rentals, and payments). The objective is to answer key operational and revenue questions to help store management optimize inventory, customer retention, and film category investments.

---

## 🗄️ Database Schema (ERD)
The analysis queries multiple interconnected tables using primary and foreign key relationships across the Sakila schema:

![Sakila Database ERD](sakila_schema_erd.png)

---

## 🛠️ SQL Techniques Demonstrated
* **Multi-Table Joins:** `INNER JOIN` and `LEFT JOIN` across `payment`, `rental`, `inventory`, `film`, `film_category`, `category`, `customer`, and `store`.
* **Aggregations & Grouping:** `SUM()`, `COUNT()`, `AVG()`, `GROUP BY`, and `HAVING` for revenue and rental volume metrics.
* **Common Table Expressions (CTEs) & Subqueries:** Modularized multi-step logic for customer lifetime value and rental frequency segmentation.
* **Window Functions:** `RANK()`, `DENSE_RANK()`, and running totals (`SUM() OVER()`) to track monthly revenue growth and top-performing films per category.
* **Date & Conditional Logic:** `CASE WHEN`, `DATE_FORMAT()`, and `DATEDIFF()` to analyze late returns and seasonal rental trends.

---

## 🔍 Key Business Questions Explored
1. **Revenue by Film Category:** Which film genres generate the highest total rental revenue and average payment per rental?
2. **Store Performance Comparison:** How do Store 1 and Store 2 compare in total sales, active customer base, and inventory turnover?
3. **Top Customers & Retention:** Who are the top 10 highest-spending customers, and what is their rental frequency?
4. **Monthly Revenue Trends:** How does rental volume and revenue fluctuate month-over-month?
5. **Inventory & Late Returns:** Which films have the highest rental demand versus the highest late-return rates?

---

## 📂 Repository Contents
* **`sakila_business_queries.sql`** — Complete, documented SQL script containing all business queries and analytical logic.
* **`sakila_schema_erd.png`** — Entity-Relationship Diagram (ERD) generated via MySQL Workbench reverse engineering.

---

## 🚀 How to Run
1. Ensure you have **MySQL** installed with the official **MySQL Sakila Sample Database** loaded.
2. Open `sakila_business_queries.sql` in **MySQL Workbench** (or any MySQL client).
3. Execute the queries individually or as a full script to reproduce the analytical results.
