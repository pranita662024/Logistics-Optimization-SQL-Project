# 🚚 Logistics Optimization for Delivery Routes using SQL

## 📌 Table of Contents

1. [Project Overview](#-project-overview)
2. [Business Problem](#-business-problem)
3. [Project Objectives](#-project-objectives)
4. [Project Structure](#-project-structure)
5. [Dataset Description](#-dataset-description)
6. [Tools & Technologies](#-tools--technologies)
7. [SQL Analysis & Project Tasks](#-sql-analysis--project-tasks)
8. [Key SQL Concepts](#-key-sql-concepts)
9. [Key Performance Indicators](#-key-performance-indicators)
10. [Key Insights](#-key-insights)
11. [Business Recommendations](#-business-recommendations)
12. [How to Explore the Project](#-how-to-explore-the-project)
13. [Project Limitations](#-project-limitations)
14. [Author](#-author)

---

## 📌 Project Overview

This project focuses on analyzing logistics and delivery operations for a parcel delivery company using SQL.

The objective is to evaluate delivery performance, identify operational bottlenecks, analyze route efficiency, and measure warehouse and delivery agent performance.

Using relational database tables and SQL queries, the project transforms raw logistics data into meaningful business insights that can support better operational and delivery decisions.

---

## 🎯 Business Problem

Logistics companies face several operational challenges, including:

- Delayed shipments and missed delivery timelines.
- Inefficient delivery routes and increased transportation time.
- Warehouse processing bottlenecks.
- Differences in delivery agent performance.
- Traffic-related delays affecting delivery efficiency.

These challenges can increase operational costs and negatively affect customer satisfaction.

This project uses SQL-based analysis to identify performance gaps and provide data-driven recommendations for improving logistics operations.

---

## 🎯 Project Objectives

- Clean and validate logistics datasets.
- Calculate delivery delays and identify delayed shipments.
- Analyze route performance and transportation efficiency.
- Evaluate warehouse processing performance.
- Measure and rank delivery agent efficiency.
- Analyze shipment tracking records and delay reasons.
- Generate operational KPIs to support business decisions.

---

## 📁 Project Structure

```text
Logistics-Optimization-SQL/
│
├── Dataset/
│   ├── Orders.csv
│   ├── Routes.csv
│   ├── Warehouses.csv
│   ├── Delivery_Agents.csv
│   └── Shipment_Tracking.csv
│
├── SQL Scripts/
│   ├── 01_Database_Setup.sql
│   ├── 02_Data_Cleaning.sql
│   ├── 03_Delivery_Delay_Analysis.sql
│   ├── 04_Route_Optimization.sql
│   ├── 05_Warehouse_Performance.sql
│   ├── 06_Delivery_Agent_Performance.sql
│   ├── 07_Shipment_Tracking_Analysis.sql
│   └── 08_Logistics_KPIs.sql
│
├── Results/
│   └── Query_Results/
│
├── Presentation/
│
└── README.md
```

*Folder and script names should match the actual files uploaded to the repository.*

---

## 📊 Dataset Description

The project uses five relational tables representing different parts of the logistics process.

| Table | Description |
|---|---|
| Orders | Contains order and delivery-related information. |
| Routes | Stores route details, distance, and transportation information. |
| Warehouses | Contains warehouse-related information. |
| Delivery Agents | Stores delivery agent details. |
| Shipment Tracking | Records shipment checkpoints and tracking updates. |

These tables are connected through relevant identifiers to perform multi-table analysis using SQL joins.

---

## 🛠️ Tools & Technologies

- **SQL Server / MySQL:** Database management and SQL analysis.
- **SQL:** Data cleaning, querying, and KPI calculations.
- **Git:** Version control.
- **GitHub:** Project documentation and code sharing.

---

## 🔍 SQL Analysis & Project Tasks

### 1. Data Cleaning & Validation

- Identified and removed duplicate records.
- Handled missing and NULL values.
- Standardized date fields.
- Validated delivery dates and relevant records.

### 2. Delivery Delay Analysis

- Calculated delivery delays.
- Identified routes with the highest average delays.
- Analyzed warehouse-wise delivery delays.
- Ranked warehouses based on delay performance.

### 3. Route Optimization Analysis

- Calculated average delivery time by route.
- Analyzed the impact of traffic delays.
- Evaluated distance efficiency.
- Identified poorly performing routes.

### 4. Warehouse Performance Analysis

- Analyzed warehouse processing time.
- Identified delayed shipments by warehouse.
- Detected potential warehouse bottlenecks.
- Ranked warehouses based on operational performance.

### 5. Delivery Agent Performance Analysis

- Calculated on-time delivery percentages.
- Ranked delivery agents based on performance.
- Compared delivery speed across agents.

### 6. Shipment Tracking Analysis

- Identified the last recorded shipment checkpoint.
- Analyzed shipment delay reasons.
- Identified orders with multiple delayed checkpoints.

### 7. Logistics KPI Analysis

Generated key operational metrics to evaluate overall logistics performance and support business decisions.

---

## 💻 Key SQL Concepts

The project demonstrates practical SQL concepts used in data analyst roles:

| SQL Concept | Application |
|---|---|
| INNER JOIN | Combining related logistics tables. |
| LEFT JOIN | Identifying records with missing related information. |
| GROUP BY | Summarizing operational performance. |
| ORDER BY | Sorting results by performance. |
| CASE WHEN | Categorizing delivery performance. |
| CTEs | Organizing complex queries. |
| Window Functions | Performing calculations across grouped records. |
| ROW_NUMBER() | Assigning sequential rankings. |
| RANK() | Ranking routes, warehouses, and agents. |
| DENSE_RANK() | Ranking records without gaps. |
| Aggregate Functions | Calculating totals, averages, and counts. |
| Date Functions | Calculating delivery and processing durations. |
| Subqueries | Performing nested analytical calculations. |

---

## 📈 Key Performance Indicators (KPIs)

The following KPIs are used to evaluate logistics operations:

| KPI | Purpose |
|---|---|
| Average Delivery Delay | Measures the average delay in deliveries. |
| On-Time Delivery % | Measures the percentage of orders delivered on time. |
| Average Traffic Delay | Evaluates the impact of traffic on delivery operations. |
| Regional Performance | Compares delivery performance across regions. |

---

## 💡 Key Insights

The analysis focuses on identifying:

- Routes with the highest average delivery delays.
- Warehouses contributing to shipment processing bottlenecks.
- Delivery agents with stronger on-time delivery performance.
- The impact of traffic on delivery duration.
- Shipment checkpoints and recurring delay reasons.
- Regional differences in logistics performance.

*Specific numerical findings can be added here after reviewing the final SQL query results.*

---

## 🚀 Business Recommendations

Based on the analysis, logistics management can consider the following actions:

- Review consistently delayed routes and evaluate alternative routes.
- Improve warehouse processes where shipment delays are concentrated.
- Recognize high-performing delivery agents and investigate performance gaps.
- Consider traffic patterns when planning delivery schedules.
- Monitor shipment checkpoints to identify delays earlier.
- Track logistics KPIs regularly to improve operational efficiency.

---

## 📂 How to Explore the Project

1. Clone or download this repository.
2. Import the CSV files from the `Dataset` folder into your SQL database.
3. Execute the database setup script.
4. Run the SQL scripts in sequence.
5. Review the query outputs and saved results.
6. Explore the analysis to understand the operational findings and recommendations.

---

## ⚠️ Project Limitations

- The analysis depends on the accuracy and completeness of the available dataset.
- Route optimization findings are based on the available route and delivery information.
- Traffic-related analysis is limited to the traffic data recorded in the dataset.
- Recommendations should be validated against real operational conditions before implementation.

---

## 👩‍💻 Author

**Pranita Shirsekar**

Aspiring Data Analyst

**Technical Skills:**
- SQL
- Power BI
- Python
- Microsoft Excel
- Data Cleaning & Analysis
- Business Analytics

**GitHub:** [pranita662024](https://github.com/pranita662024)

**LinkedIn:** [Pranita Shirsekar](https://www.linkedin.com/in/pranita-shirsekar-9a8a4128b/)

---

⭐ If you find this project useful, feel free to explore the SQL scripts and analysis.
