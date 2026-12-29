# 🛒 Zepto Inventory Data Analysis | SQL Project

![SQL](https://img.shields.io/badge/SQL-MySQL-blue)
![Project](https://img.shields.io/badge/Project-Data%20Analysis-green)
![Status](https://img.shields.io/badge/Status-Completed-success)

## 📌 Project Overview

This project focuses on analyzing Zepto's inventory dataset using **MySQL** to extract meaningful business insights related to product pricing, discounts, stock availability, and inventory management.

The objective is to explore and clean raw inventory data, perform SQL-based analysis, and answer real-world business questions that can support better inventory and pricing decisions.

## 🎯 Project Objectives

- Explore and understand the inventory dataset.
- Identify missing values and duplicate product records.
- Clean invalid pricing records.
- Analyze product discounts and stock availability.
- Calculate estimated inventory value across categories.
- Identify business insights using SQL queries.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database management and analysis |
| MySQL Workbench | SQL development environment |
| SQL | Data exploration, cleaning and analysis |
| Kaggle | Dataset source |

## 📂 Dataset Description

The dataset contains product-level inventory information, including:

- Product category and name
- Maximum Retail Price (MRP)
- Discount percentage
- Discounted selling price
- Available quantity
- Product weight
- Out-of-stock status
- Product quantity

**Dataset Source:** Kaggle – Zepto Inventory Dataset

## 🔄 Project Workflow

1. Downloaded and extracted the dataset from Kaggle.
2. Created the `Zepto` database in MySQL.
3. Designed the inventory table using appropriate SQL data types.
4. Imported the CSV dataset into MySQL Workbench.
5. Performed initial data exploration.
6. Checked for NULL values and duplicate product names.
7. Identified and removed invalid zero-MRP records.
8. Converted price values into rupees.
9. Developed SQL queries to answer business questions.

## 🔍 SQL Analysis & Business Questions

### 1. Data Exploration
- Counted total inventory records.
- Retrieved sample records.
- Checked missing values.
- Identified distinct product categories.
- Analyzed in-stock and out-of-stock products.
- Identified repeated product names.

### 2. Data Cleaning
- Identified products with zero MRP or selling price.
- Removed records with zero MRP.
- Converted pricing values into rupees.

### 3. Business Insights

| No. | Business Question | SQL Concepts |
|---|---|---|
| 1 | Top 10 best-value products based on discount percentage | DISTINCT, ORDER BY, LIMIT |
| 2 | High-MRP products that are out of stock | WHERE, AND |
| 3 | Estimated inventory value by category | SUM, GROUP BY |
| 4 | Products with MRP above ₹500 and discount below 10% | WHERE |
| 5 | Top 5 categories with the highest average discount | AVG, GROUP BY |
| 6 | Price per gram for products weighing at least 100g | Calculations, ROUND |
| 7 | Classification of products by weight | CASE WHEN |
| 8 | Total inventory weight per category | SUM, GROUP BY |

## 📸 Project Screenshots

### Database & Table Creation
![Data](screenshots/Data.png)

### Data Exploration
![Data Exploration](screenshots/Data Exploration.png)

### Data Cleaning
![Data Cleaning](screenshots/Data Cleaning and Transformation.png)

### Business Insights
![Business Insights](screenshots/Business_Insight.png)

## 📚 Key Learnings

- Hands-on experience with MySQL and real-world inventory data.
- Understanding of data exploration and data cleaning.
- Applying aggregate functions to business problems.
- Writing SQL queries to extract actionable insights.
- Understanding inventory value, pricing and discount analysis.

## 👩‍💻 Author

**Ishita Gujarathi**

Aspiring Data Analyst | SQL | Excel | Data Analytics

---

⭐ If you find this project useful, feel free to explore the SQL queries and share your feedback!