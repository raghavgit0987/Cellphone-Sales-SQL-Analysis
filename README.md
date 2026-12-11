# 📱 Cellphone Retail Sales & Customer Behavior Analysis (SQL Server)

## 📌 Project Overview
This project analyzes historical cellphone retail transactions across multiple years, regions, and manufacturers using **Microsoft SQL Server (T-SQL)**. The goal is to uncover actionable business insights around product demand, manufacturer market share, regional sales performance, and high-value customer spending patterns.

---

## 🗂️ Repository Structure
* `cellphone_data_analysis (Create Database and Tables).sql` — DDL and DML scripts to create the `db_SQLCaseStudies` database, build the star schema, and populate sample records.
* `cellphone_data_analysis Answer_Template.sql` — Complete T-SQL solutions answering 10 core business questions.

---

## 🏗️ Database Schema (Star Schema)
The database (`db_SQLCaseStudies`) is structured around a central fact table surrounded by five dimension tables:

* **`FACT_TRANSACTIONS`**: Transaction-level sales records (`IDModel`, `IDCustomer`, `IDLocation`, `Date`, `TotalPrice`, `Quantity`).
* **`DIM_MANUFACTURER`**: Brand details (`IDManufacturer`, `Manufacturer_Name`).
* **`DIM_MODEL`**: Product catalog and pricing (`IDModel`, `Model_Name`, `Unit_Price`, `IDManufacturer`).
* **`DIM_CUSTOMER`**: Customer contact records (`IDCustomer`, `Customer_Name`, `Email`, `Phone`).
* **`DIM_LOCATION`**: Geographic hierarchy (`IDLocation`, `ZipCode`, `Country`, `State`, `City`).
* **`DIM_DATE`**: Calendar attributes (`Date`, `Year`, `Quarter`, `Month`).

---

## 🛠️ SQL Skills & Techniques Demonstrated
* **Multi-Table Joins:** Complex `INNER JOIN` operations across fact and dimension tables.
* **Window Functions:** Used `LAG()` with `PARTITION BY` and `ORDER BY` to track year-over-year customer spend and calculate percentage changes.
* **Set Operators:** Applied `INTERSECT` to identify consistent multi-year top-performing models and `UNION ALL` to combine annual rankings.
* **Subqueries & Filtering:** Used nested subqueries (`IN`, `NOT IN`, scalar comparisons) alongside `GROUP BY`, `HAVING`, and `TOP ... WITH TIES` for accurate tie-handling.

---

## 📊 Key Business Questions Solved
1. **Market Reach (2005–Present):** Identified all states with active cellphone buyers from 2005 onward.
2. **Brand Regional Dominance:** Determined the top US state by unit volume for **Samsung** devices.
3. **Granular Transaction Volume:** Calculated transaction counts broken down by phone model, zip code, and state.
4. **Entry-Level Pricing:** Identified the lowest-priced cellphone model in the catalog along with its unit price.
5. **Top Manufacturer Pricing Analysis:** Ranked the top 5 manufacturers by total sales quantity and computed the average selling price for each of their models.
6. **High-Value Customer Segmentation:** Filtered customers whose average transaction spend in 2009 exceeded $500.
7. **Consistent Best-Sellers:** Used `INTERSECT` and `TOP 5 WITH TIES` to find phone models ranking in the top 5 by quantity simultaneously across 2008, 2009, and 2010.
8. **Runner-Up Manufacturer Performance:** Identified the 2nd highest-grossing manufacturers in both 2009 and 2010 while handling potential ties.
9. **New Brand Penetration:** Isolated manufacturers that generated sales in 2010 after recording zero sales in 2009.
10. **Top 100 Customer YoY Retention & Spend:** Evaluated the top 100 lifetime spenders across their active years—calculating annual average spend, average quantity, and year-over-year percentage change in spend.

---

## 🚀 How to Run This Project
1. Open **SQL Server Management Studio (SSMS)** or Azure Data Studio.
2. Execute `cellphone_data_analysis (Create Database and Tables).sql` to create `db_SQLCaseStudies` and load all tables.
3. Run `USE db_SQLCaseStudies;` and execute the queries inside `cellphone_data_analysis Answer_Template.sql`.
