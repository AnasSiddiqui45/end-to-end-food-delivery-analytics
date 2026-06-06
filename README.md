# 🍔 Food Delivery Business Intelligence System

## 📌 Project Overview

This project develops an end-to-end Business Intelligence solution for a food delivery platform using Python, SQL, Excel, and Power BI. The objective is to transform raw transactional data into actionable business insights by analyzing customer behavior, restaurant performance, operational efficiency, delivery operations, and revenue trends.

The project simulates a real-world food delivery ecosystem using synthetic datasets and applies multiple analytical techniques to support business decision-making.

---

# 🎯 Problem Statement

Food delivery platforms generate large amounts of transactional and operational data. Without structured analysis, businesses struggle to identify customer patterns, monitor operational performance, optimize restaurant partnerships, and improve profitability.

This project addresses these challenges by building an analytical workflow capable of generating insights from multiple business dimensions.

---

# 🎯 Objectives

* Analyze customer behavior and spending patterns
* Evaluate restaurant performance and ratings
* Study operational efficiency using delivery metrics
* Monitor revenue growth and transaction trends
* Identify cancellation patterns and business bottlenecks
* Build interactive dashboards for decision-making
* Generate actionable business recommendations

---

# 🛠️ Tools & Technologies Used

| Tool     | Purpose                                  |
| -------- | ---------------------------------------- |
| Python   | Data generation, preprocessing, EDA      |
| SQL      | Business analysis and querying           |
| Excel    | KPI reporting and dashboards             |
| Power BI | Interactive dashboards and visualization |
| GitHub   | Version control and project hosting      |

---

# 📂 Dataset Description

The project uses synthetic datasets designed to simulate food delivery operations.

### Tables Used:

### Customers Table

Contains:

* customer_id
* customer_name
* city
* signup_date
* customer_segment

### Orders Table

Contains:

* order_id
* customer_id
* restaurant_id
* order_value
* status
* order_time
* discount_applied

### Restaurants Table

Contains:

* restaurant_id
* restaurant_name
* city
* rating

### Delivery Table

Contains:

* delivery_partner_id
* delivery_time
* delivery_delay
* distance

### Payments Table

Contains:

* payment_method
* payment_status

---

# 🔄 Project Workflow

Dataset Generation
↓
Data Cleaning & Validation
↓
Exploratory Data Analysis (EDA)
↓
SQL Business Analysis
↓
Excel Dashboard Development
↓
Power BI Dashboard Development
↓
Business Insights & Recommendations

---

# 🧹 Data Preparation & EDA

The dataset was validated using multiple preprocessing techniques:

* Missing value analysis
* Duplicate checks
* Data type verification
* Relationship validation
* Dataset consistency checks

EDA helped identify:

* Revenue patterns
* Customer behavior trends
* Delivery performance variations
* Order distribution trends

---

# 🗄️ SQL Analysis

SQL was used for:

* Revenue analysis
* Customer segmentation
* Restaurant ranking
* Cancellation analysis
* Payment analysis
* Delivery performance evaluation
* Advanced window function analysis

Advanced SQL concepts used:

* Joins
* Subqueries
* CTEs
* Window Functions
* Ranking Functions
* Aggregations

---

# 📊 Excel Dashboard

Excel dashboards were created using:

* Pivot Tables
* Pivot Charts
* KPI Cards
* Slicers
* Revenue Analysis
* Customer Segmentation

Dashboard Metrics:

* Revenue
* Orders
* Cancellation %
* Customer Segments
* Restaurant Performance

---

# 📈 Power BI Dashboard

Power BI dashboards include:

## Executive Dashboard

* Revenue KPIs
* Revenue Trends
* City Analysis
* Order Analysis

## Customer Analysis

* Customer Segmentation
* Customer Spend
* Repeat Customers

## Delivery & Operations

* Delivery Delays
* Delivery Efficiency
* Cancellation Analysis

## Restaurant Analysis

* Restaurant Revenue
* Ratings vs Revenue
* Top Restaurants

Advanced features implemented:

* Drill Down
* Drill Through
* Navigation Buttons
* Slicers
* DAX Measures
* Interactive Filtering

---

# 🔍 Key Insights

* Revenue concentration exists among metropolitan cities
* Regular customers contribute highest revenue
* Night-time orders dominate platform demand
* Delivery efficiency directly impacts customer experience
* Restaurant revenue is concentrated among top performers
* Cancellation rates affect profitability

---

# 💡 Business Recommendations

* Improve cancellation management
* Optimize delivery resources during peak hours
* Focus marketing efforts on high-performing cities
* Improve lower-performing restaurants
* Strengthen customer retention initiatives

---

# 🚀 Future Scope

* Real-time dashboard integration
* Customer churn prediction
* Demand forecasting models
* Delivery route optimization
* Live API integration
* Recommendation systems

---

# 📷 Dashboard Screenshots

(Add screenshots here)

* Executive Dashboard
* Customer Analysis
* Operations Dashboard
* Restaurant Dashboard

---

# 📁 Repository Structure

```text
datasets/
sql/
python/
excel_dashboard/
powerbi/
screenshots/
documentation/
README.md
```

---

# 👨‍💻 Author

Anas Siddiqui

End-to-End Data Analytics Project using Python, SQL, Excel, and Power BI.
