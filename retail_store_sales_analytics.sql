-- =========================================================================
-- PROJECT: Retail Store Sales Analytics (End-to-End SQL Portfolio Project)
-- AUTHOR: Anuj Pagare
-- ENVIRONMENT: MySQL Workbench
-- DATABASE ENGINE: MySQL Server
-- =========================================================================

-- =========================================================================
-- PHASE 1: DATABASE INITIALIZATION & SCHEMA SETUP
-- =========================================================================

-- Creating a fresh database for retail analytics
CREATE DATABASE IF NOT EXISTS retail_store_db;
USE retail_store_db;

-- 1. Creating 'stores_info' Table to hold structural properties
CREATE TABLE IF NOT EXISTS stores_info (
    Store INT PRIMARY KEY,
    Type VARCHAR(10),
    Size INT
);
    
-- 2. Creating 'sales_records' Table for transactional logs
-- [Note]: Date is kept as VARCHAR initially to prevent import format conflicts
CREATE TABLE IF NOT EXISTS sales_records (
    Store INT,
    Dept INT,
    Date VARCHAR(20),
    Weekly_Sales DECIMAL(15, 2),
    IsHoliday VARCHAR(10)
);
    
-- 3. Creating 'store_features' Table for environmental & macro dimensions
-- [Note]: Economic indicators kept as VARCHAR to handle 'NA' missing values cleanly
CREATE TABLE IF NOT EXISTS store_features (
    Store INT,
    Date VARCHAR(20),
    Temperature DECIMAL(10, 2),
    Fuel_Price DECIMAL(10, 3),
    MarkDown1 VARCHAR(20),
    MarkDown2 VARCHAR(20),
    MarkDown3 VARCHAR(20),
    MarkDown4 VARCHAR(20),
    MarkDown5 VARCHAR(20),
    CPI VARCHAR(50),
    Unemployment VARCHAR(50),
    IsHoliday VARCHAR(10)
);


-- =========================================================================
-- PHASE 2: DATA INTEGRITY & BASELINE VERIFICATION
-- =========================================================================
-- Purpose: Ensuring all rows from raw CSV layers loaded cleanly via LOAD DATA INFILE.

SELECT COUNT(*) AS Total_Stores_Loaded FROM stores_info;
SELECT COUNT(*) AS Total_Sales_Rows_Loaded FROM sales_records;
SELECT COUNT(*) AS Total_Feature_Rows_Loaded FROM store_features;


-- =========================================================================
-- PHASE 3: DATA CLEANING, STANDARDIZATION & INTEGRITY CHECK
-- =========================================================================

-- Q1: Temporarily disabling safe updates to perform batch transformations
SET SQL_SAFE_UPDATES = 0;

-- Q2: Transforming text-based dates (DD/MM/YYYY) into MySQL standard (YYYY-MM-DD)
-- UPDATE sales_records SET Date = STR_TO_DATE(Date, '%d/%m/%Y');

-- UPDATE store_features SET Date = STR_TO_DATE(Date, '%d/%m/%Y');

-- Q3: Re-enabling safe updates for database integrity
SET SQL_SAFE_UPDATES = 1;

-- Q4: Verification of data cleaning across temporal layers
SELECT Date FROM sales_records LIMIT 5;
SELECT Date FROM store_features LIMIT 5;

-- Q5: Checking for structural NULLs in critical revenue metrics
SELECT 
    COUNT(*) AS Total_Sales_Rows,
    COUNT(CASE WHEN Weekly_Sales IS NULL THEN 1 END) AS Null_Sales_Count
FROM sales_records;

-- Q6: Investigating missing records ('NA' strings) in Macroeconomic features
SELECT 
    COUNT(*) AS Total_Feature_Rows,
    COUNT(CASE WHEN Unemployment = 'NA' THEN 1 END) AS Unemployment_NA_Count
FROM store_features;

-- Q7: Quantify Missing Values in Markdown Promotional Columns
-- Purpose: Calculating the exact count of missing or unrecorded entries in promotional fields (Markdown 1-5).
-- This handles blanks, NULLs, and 'NA' strings to show full data sparsity awareness.
SELECT 
    COUNT(*) AS Total_Records,
    COUNT(CASE WHEN MarkDown1 = 'NA' OR MarkDown1 = '' OR MarkDown1 IS NULL THEN 1 END) AS Markdown1_Missing_Count,
    COUNT(CASE WHEN MarkDown2 = 'NA' OR MarkDown2 = '' OR MarkDown2 IS NULL THEN 1 END) AS Markdown2_Missing_Count,
    COUNT(CASE WHEN MarkDown3 = 'NA' OR MarkDown3 = '' OR MarkDown3 IS NULL THEN 1 END) AS Markdown3_Missing_Count,
    COUNT(CASE WHEN MarkDown4 = 'NA' OR MarkDown4 = '' OR MarkDown4 IS NULL THEN 1 END) AS Markdown4_Missing_Count,
    COUNT(CASE WHEN MarkDown5 = 'NA' OR MarkDown5 = '' OR MarkDown5 IS NULL THEN 1 END) AS Markdown5_Missing_Count
FROM store_features;

-- Q8: Check for Empty or 'NA' Records in Core Economic Indicators
-- Purpose: Validating data completeness for CPI and Unemployment parameters.
SELECT 
    COUNT(CASE WHEN CPI = 'NA' OR CPI IS NULL THEN 1 END) AS CPI_Missing_Count,
    COUNT(CASE WHEN Unemployment = 'NA' OR Unemployment IS NULL THEN 1 END) AS Unemployment_Missing_Count
FROM store_features;


-- =========================================================================
-- PHASE 4: BUSINESS INTELLIGENCE & PROGRESSIVE ANALYTICAL QUERIES
-- =========================================================================

-- STEP 1: Single Table Aggregations (Basic Level)
-- Purpose: Identifying the top 10 most profitable departments across the entire retail chain.
-- Concepts Used: GROUP BY, SUM, ORDER BY, LIMIT
SELECT 
    Dept AS Department_Number,
    ROUND(SUM(Weekly_Sales), 2) AS Total_Department_Sales
FROM sales_records
GROUP BY Dept
ORDER BY Total_Department_Sales DESC
LIMIT 10;


-- STEP 2: Categorical Data Grouping (Intermediate Level)
-- Purpose: Comparing average weekly sales to analyze consumer demand elasticity during holidays.
-- Concepts Used: GROUP BY, AVG, ORDER BY
SELECT 
    IsHoliday,
    ROUND(AVG(Weekly_Sales), 2) AS Average_Weekly_Sales_USD
FROM sales_records
GROUP BY IsHoliday;


-- STEP 3: Relational Schema Consolidation (Moving into Joins)
-- Purpose: Blending distinct transactional rows with environmental features into a single analytical view.
-- Concepts Used: INNER JOIN, LIMIT
SELECT 
    s.Store, 
    st.Type AS Store_Type, 
    st.Size AS Store_Size, 
    s.Dept, 
    s.Date, 
    s.Weekly_Sales, 
    f.Temperature, 
    f.Fuel_Price, 
    f.Unemployment
FROM sales_records s
INNER JOIN stores_info st ON s.Store = st.Store
INNER JOIN store_features f ON s.Store = f.Store AND s.Date = f.Date
LIMIT 100;


-- STEP 4: Relational Aggregations (Advanced-Intermediate Level)
-- Purpose: Determining which structural store category (Type A, B, or C) yields the highest cumulative revenue.
-- Concepts Used: INNER JOIN, GROUP BY, SUM, ORDER BY
SELECT 
    st.Type AS Store_Type,
    ROUND(SUM(s.Weekly_Sales), 2) AS Total_Sales_USD
FROM sales_records s
INNER JOIN stores_info st ON s.Store = st.Store
GROUP BY st.Type
ORDER BY Total_Sales_USD DESC;


-- STEP 5: Complex Multi-Conditional Analytics (Advanced Portfolio Level)
-- Purpose: Assessing retail performance filters under high macroeconomic overheads (Fuel Price > 3.5).
-- Concepts Used: INNER JOIN, WHERE, GROUP BY, AVG, ORDER BY, LIMIT
SELECT 
    s.Store,
    ROUND(AVG(s.Weekly_Sales), 2) AS Avg_Sales_During_High_Fuel
FROM sales_records s
INNER JOIN store_features f ON s.Store = f.Store AND s.Date = f.Date
WHERE f.Fuel_Price > 3.5
GROUP BY s.Store
ORDER BY Avg_Sales_During_High_Fuel DESC
LIMIT 10;

-- =========================================================================
-- END OF SCRIPT - 
-- =========================================================================