# Retail Store Sales Analytics (SQL Portfolio Project)

## 📊 Project Overview
This project delivers an end-to-end SQL data quality audit and business intelligence solution using **MySQL**. Working with a large retail dataset containing over **420,000+ operational records**, the project moves systematically from database initialization to deep relational analytics. It focuses heavily on analyzing real-world data issues like missing values (data sparsity) and tracking key business performance metrics.

---

## 💻 Source Code
* 📜 **[View Full SQL Script & Queries](./retail_store_sales_analytics.sql)** *(Click here to view the complete production-ready code, schema setup, and optimization scripts in this repository)*

---

## 🎯 Key Business Objectives
1. **Database Architecture:** Built solid relational tables to handle retail branch details, external economic features, and massive transaction logs.
2. **Data Quality & Sparsity Audit:** Isolated and quantified missing data, empty strings, and 'NA' exceptions within promotional fields and economic indices to ensure analytical integrity.
3. **Progressive Business Intelligence:** Structured step-by-step business intelligence inquiries using Multi-Table Joins, Aggregations, and Advanced Filters to uncover hidden sales trends.

---

## 💻 Database Schema & Structure
The project sets up the `retail_store_db` ecosystem with three interconnected tables:
* **`stores_info`**: Contains physical branch details (Store ID, Classification Type, and Square Footage).
* **`sales_records`**: Core transaction ledger storing 420,000+ rows of weekly historical departmental revenue logs.
* **`store_features`**: Environmental and macroeconomic overlays (Temperature, Fuel Index, Markdown promotions, CPI, and Unemployment metrics).

---

## 🛠️ Data Cleaning & Quality Checks
### Quantifying Sparse Data & Missing Markdowns
Real-world promotional data is highly sparse because discounts are seasonal. The data quality audit focused on tracking exactly how many records are missing or unrecorded across the marketing markdown layers (`MarkDown1` to `MarkDown5`) and validating core economic indicators like CPI and Unemployment before utilizing them in core business logic.

---

## 🚀 Progressive Business Inquiries (Step-by-Step Logic)

### STEP 1: Department Profitability Index
* **Business Objective:** Identified and indexed the top 10 highest-grossing departments across the entire retail chain to understand core revenue drivers.

### STEP 2: Holiday Sales Elasticity Profile
* **Business Objective:** Compared average weekly sales to analyze consumer spending behavior and demand fluctuations during holiday weeks versus regular operational weeks.

### STEP 3: Relational Schema Consolidation
* **Business Objective:** Blended distinct transactional metrics with spatial environmental factors (Temperature, Fuel Price, Unemployment) to build a unified multi-table data matrix.

### STEP 4: Store Category Benchmarking
* **Business Objective:** Evaluated absolute cumulative revenue performance across different structural store classifications (Type A, B, and C) to identify top-performing business formats.

### STEP 5: Macroeconomic Overhead Impact
* **Business Objective:** Isolated localized store performance metrics under volatile macroeconomic environments (specifically analyzing sales trends where regional Fuel Prices exceeded $3.50).

---

## 🛠️ Technical Proficiencies Demonstrated
* **Database Platform:** MySQL Server / MySQL Workbench
* **Advanced SQL Concepts:** Multi-Table Relational Connections (`INNER JOIN`), Conditional Data Profiling (`CASE WHEN`), Selective Aggregations (`SUM`, `AVG`), Multi-Level Sorting, Data Standardization, and Safe Update Handling.
