# Project-Unicorn-Sales-Analytics

## Overview

Project Unicorn is a sales analysis project for a US office-supplies retailer, answering business questions on customers, products, regions and profitability using **SQL (PostgreSQL)** and **Excel / Google Sheets**.

## Objective

Query a relational sales database (customers, orders, order details, products), consolidate it into one master dataset (Jan 2015 – Dec 2018, ~10,000 order lines), and answer stakeholder questions on sales, profit, discounts and shipping.

---

## Project Stages

### 1. Data Exploration (SQL)
- Explored the four database tables: **customers**, **orders**, **order_details** and **product**
- Answered business questions with `JOIN`, `GROUP BY`, `HAVING`, subqueries and aggregate functions
- Joined all tables into one master dataset with `FULL JOIN` and exported it as a .csv

### 2. Data Preparation (Excel / Google Sheets)
- Added a **month** column from the order date
- Calculated **Unit Price (Before Discount)** = Sales / ((1 − Discount) × Quantity)
- Calculated **Delivery Lead Time** = Ship Date − Order Date, with a green-to-red colour scale
- Concatenated customer name, city and state into one field

### 3. Analysis (Excel / Google Sheets)
- Answered 19 business questions with `SUMIF`, `AVERAGE`, `FILTER`, `INDEX`, `UNIQUE` and pivot tables
- Categorised every order as **High**, **Low** or **Loss** with an `IFS` formula, colour-coded with conditional formatting
- Built a dynamic **category → product** dropdown that returns the unit price

### 4. Analysis & Insights
- Extracted key insights on profitability, discounts and customers
---

## Deliverables

| Artifact |
|---|
| SQL Queries |
| Master Dataset (.csv, all tables joined) |
| Excel Workbook (calculated columns, pivot tables, consolidated answers) |

---

## Key Insights

> Figures are from the joined master dataset (2015–2018) unless stated otherwise; sales and profit in USD.

### Profitability
1. **Heavy Discounts Destroy Profit** — Order lines with a discount of **30% or more** were loss-making almost every time, with a combined loss of **~$134K**. Lines with no discount lost money only **1.6%** of the time.
2. **Furniture Sells but Barely Profits** — Furniture brought in **32%** of sales but only **6.5%** of profit. Technology brought in **36%** of sales and **51%** of profit.
3. **One in Five Orders Loses Money** — **2,029** order lines were categorised as "Loss" (profit ≤ 0) in the Excel analysis.

### Customers & Regions
1. **New York City Leads** — New York City was the top city for sales and the most profitable city in 2015 (**$14,753**). California was the most profitable state (**$76,368**).
2. **Consumer-Led Customer Base** — Of **795** customers, **52%** are Consumer, **30%** Corporate and **19%** Home Office.
3. **Standard Class Dominates Shipping** — **5,968** orders shipped via Standard Class.
---

## Tools/ Platforms Used

- **PostgreSQL** — Querying and joining the database tables
- **Google Sheets / Excel** — Calculated columns, pivot tables, conditional formatting and dropdowns

---

> **Note:** The Excel analysis was a team project. Questions 11–15 were solved with Alberto and questions 16–19 with Paul.
