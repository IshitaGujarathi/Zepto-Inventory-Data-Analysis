# 🛒 Zepto Inventory Data Analysis | SQL Project

<p align="center">
  <img src="https://img.shields.io/badge/SQL-MySQL-blue?style=for-the-badge&logo=mysql&logoColor=white" />
  <img src="https://img.shields.io/badge/Data_Analytics-Project-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Status-Completed-success?style=for-the-badge" />
</p>

## 📌 Project Overview

This project focuses on analyzing Zepto's inventory dataset using **MySQL** to uncover meaningful business insights related to product pricing, discounts, stock availability, and inventory management.

The project involves importing raw inventory data from Kaggle, performing data exploration and cleaning, and writing SQL queries to answer real-world business questions.

The main objective is to understand inventory patterns and generate insights that can support better pricing and inventory management decisions.

## 🎯 Project Objectives

- Explore and understand the Zepto inventory dataset.
- Identify missing values and repeated product names.
- Detect and remove invalid pricing records.
- Analyze product discounts and stock availability.
- Calculate estimated inventory value across product categories.
- Analyze product weight and price per gram.
- Extract meaningful business insights using SQL.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database management and analysis |
| MySQL Workbench | SQL development environment |
| SQL | Data exploration, cleaning and analysis |
| Kaggle | Dataset source |
| Git & GitHub | Version control and project hosting |

## 📂 Dataset Description

The dataset contains product-level inventory information, including:

- Product category and name
- Maximum Retail Price (MRP)
- Discount percentage
- Discounted selling price
- Available quantity
- Product weight in grams
- Out-of-stock status
- Product quantity

**Dataset Source:** Kaggle – Zepto Inventory Dataset

## 🔄 Project Workflow

1. Downloaded and extracted the Zepto inventory dataset from Kaggle.
2. Created the `Zepto` database in MySQL.
3. Designed the inventory table using appropriate SQL data types.
4. Imported the CSV dataset into MySQL Workbench.
5. Performed initial data exploration.
6. Checked for NULL values and repeated product names.
7. Identified products with zero MRP and removed zero-MRP records.
8. Converted price values from paise into rupees.
9. Developed SQL queries to solve business-related questions.
10. Analyzed inventory, pricing, discounts and product categories.

## 🔍 SQL Analysis & Business Insights

### 1️⃣ Data Exploration

- Counted the total number of records.
- Retrieved sample records from the dataset.
- Checked for missing and NULL values.
- Identified distinct product categories.
- Analyzed in-stock and out-of-stock products.
- Identified product names appearing multiple times.

### 2️⃣ Data Cleaning

- Identified products with zero MRP or discounted selling price.
- Removed records with zero MRP.
- Converted price values from paise into rupees.
- Prepared the dataset for further analysis.

### 3️⃣ Business Insights

| No. | Business Question | SQL Concepts |
|:---:|---|---|
| 01 | What are the top 10 products based on discount percentage? | DISTINCT, ORDER BY, LIMIT |
| 02 | Which high-MRP products are currently out of stock? | WHERE, AND |
| 03 | What is the estimated inventory value for each category? | SUM, GROUP BY |
| 04 | Which products have MRP above ₹500 and discount below 10%? | WHERE |
| 05 | Which 5 categories offer the highest average discount? | AVG, GROUP BY |
| 06 | What is the price per gram for products weighing at least 100g? | ROUND, Calculations |
| 07 | How can products be classified into low, medium and bulk weight categories? | CASE WHEN |
| 08 | What is the total inventory weight per category? | SUM, GROUP BY |

## 📸 Project Screenshots

### 1. Database & Table Creation

![Database and Table Creation](screenshots/Data.png)

### 2. Data Exploration

![Data Exploration](screenshots/Data%20Exploration.png)

### 3. Data Cleaning & Transformation

![Data Cleaning and Transformation](screenshots/Data%20Cleaning%20and%20Transformation.png)

### 4. Business Insights

![Business Insights](screenshots/Business_Insight.png)

## 💡 Key Learnings

- Gained practical experience working with real-world inventory data.
- Developed an understanding of SQL-based data exploration and cleaning.
- Learned to apply aggregate functions to business problems.
- Improved SQL querying skills using filtering, grouping and sorting.
- Understood inventory valuation, product pricing and discount analysis.
- Learned how to translate business questions into SQL queries.

## 📁 Repository Structure

```text
Zepto-Inventory-Analysis_SQL/
│
├── screenshots/
│   ├── Data.png
│   ├── Data Exploration.png
│   ├── Data Cleaning and Transformation.png
│   └── Business_Insight.png
│
├── zepto_analysis.sql
├── zepto_v2.csv
├── README.md
└── .gitignore
```

## 👩‍💻 Author

### Ishita Gujarathi

🎓 Aspiring Data Analyst

**Technical Skills:** SQL | MySQL | Excel | Data Analytics

**Project:** Zepto Inventory Data Analysis

---

## Project Status
Completed ✅

---

**Thank you for visiting my project!**

