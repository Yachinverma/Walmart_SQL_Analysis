# Walmart Sales SQL Analysis

## Overview

This project analyzes Walmart sales data using **MySQL**. The dataset is explored through SQL queries to answer various business questions related to sales performance, customer behavior, product trends, revenue, and branch performance.

The project also includes **feature engineering** by creating new columns from existing date and time fields to make analysis more meaningful.

---

## Dataset Information

The dataset contains transaction-level sales records with details such as:

* Invoice ID
* Branch
* City
* Customer Type
* Gender
* Product Line
* Unit Price
* Quantity
* VAT
* Total Sales
* Date
* Time
* Payment Method
* Cost of Goods Sold (COGS)
* Gross Income
* Gross Margin Percentage
* Customer Rating

---

## Database Schema

The project creates a MySQL database and sales table with appropriate data types and constraints.

**Database Name:** `salesDataWalmart`

**Table Name:** `sales`

---

## Feature Engineering

Additional columns were created to improve analysis:

### Time of Day

Transactions are categorized into:

* Morning
* Afternoon
* Evening

### Day Name

Extracted using `DAYNAME()`.

### Month Name

Extracted using `MONTHNAME()`.

---

## Business Questions Solved

### Generic Analysis

* Number of unique cities
* Number of branches

### Product Analysis

* Number of unique product lines
* Most popular payment method
* Best-selling product line
* Monthly revenue
* Month with highest COGS
* Product line with highest revenue
* City generating the highest revenue
* Product line with highest average VAT
* Branches selling more than the average quantity
* Most common product line by gender
* Average customer rating for each product line

---

## SQL Concepts Used

* CREATE DATABASE
* CREATE TABLE
* ALTER TABLE
* UPDATE
* CASE WHEN
* Aggregate Functions

  * SUM()
  * AVG()
  * COUNT()
* GROUP BY
* ORDER BY
* HAVING
* Subqueries
* DAYNAME()
* MONTHNAME()
* DISTINCT

---

## Skills Demonstrated

* SQL
* MySQL
* Data Cleaning
* Feature Engineering
* Business Analysis
* Data Aggregation
* Data Exploration
* Analytical Query Writing


---

## Key Insights

* Identified the most popular payment method.
* Determined the highest revenue-generating product lines.
* Compared sales performance across branches and cities.
* Analyzed monthly revenue and COGS trends.
* Evaluated customer ratings across different product categories.
* Performed gender-wise product line analysis.
* Created additional features to improve business reporting.

---

## Tools Used
* MySQL Workbench

---


