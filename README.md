# 🚚 DHL Logistics Performance Analysis using SQL

## 📌 Project Overview

This project demonstrates the use of **MySQL** to analyze DHL logistics and supply chain operations. The analysis focuses on shipment performance, delivery delays, warehouse efficiency, route optimization, delivery agent performance, and shipment status using SQL queries.

The project transforms raw logistics data into actionable business insights through data validation, aggregation, joins, Common Table Expressions (CTEs), and window functions.

---

# 🎯 Objectives

- Validate logistics datasets before analysis.
- Analyze shipment delays and transit times.
- Evaluate route performance and efficiency.
- Measure warehouse operational performance.
- Assess delivery agent effectiveness.
- Monitor shipment status distribution.
- Generate business insights for improving logistics operations.

---

# 🛠️ Tools & Technologies

- MySQL
- SQL
- MySQL Workbench
- Relational Database Management System (RDBMS)

---

# 📂 Database Structure

The project analyzes multiple logistics tables including:

- Orders
- Shipments
- Routes
- Warehouses
- Delivery Agents

These tables are linked using primary and foreign keys to perform comprehensive operational analysis.

---

# 📊 Project Tasks

## Task 1 – Data Quality Validation

Performed data integrity checks before analysis.

### Validation Performed

- Duplicate Order ID detection
- Duplicate Shipment ID detection
- Missing delay values
- Invalid delivery dates
- Route integrity validation

### SQL Concepts Used

- GROUP BY
- HAVING
- COUNT()
- Subqueries
- NULL Checks

---

## Task 2 – Shipment Performance Analysis

Analyzed shipment delays and delivery performance.

### Analysis

- Delivery delay calculation
- Top delayed routes
- Shipment ranking within warehouses
- Average delay by delivery type

### SQL Concepts Used

- TIMESTAMPDIFF()
- AVG()
- RANK()
- Window Functions
- JOIN

---

## Task 3 – Route Performance Analysis

Measured logistics efficiency across delivery routes.

### Analysis

- Average transit time
- Average delay by route
- Distance-to-time efficiency ratio
- Worst-performing routes
- Routes with high delay percentage

### SQL Concepts Used

- Aggregate Functions
- CASE Statements
- GROUP BY
- HAVING
- ORDER BY

---

## Task 4 – Warehouse Performance Analysis

Evaluated warehouse operational efficiency.

### Analysis

- Top warehouses with highest delays
- Total vs delayed shipments
- Warehouses exceeding global average delay
- Warehouse ranking based on on-time deliveries

### SQL Concepts Used

- Common Table Expressions (CTEs)
- Window Functions
- Aggregate Functions
- CASE
- RANK()

---

## Task 5 – Delivery Agent Performance

Measured delivery agent efficiency.

### Analysis

- Agent ranking within routes
- Agents below target on-time delivery rate
- Comparison of top and bottom performing agents
- Relationship between experience, ratings, and performance

### SQL Concepts Used

- JOIN
- RANK()
- PARTITION BY
- UNION ALL
- HAVING

---

## Task 6 – Shipment Status Analysis

Analyzed shipment status distribution.

### Analysis

- Shipment status count
- Delayed shipments by status
- Average delay per shipment status
- Shipment status percentage

### SQL Concepts Used

- GROUP BY
- Aggregate Functions
- Subqueries
- ROUND()

---

## Task 7 – Route Optimization Analysis

Performed route efficiency evaluation.

### Analysis

- Average transit time
- Route efficiency ratio
- Worst-performing routes
- High-delay routes

### SQL Concepts Used

- Aggregate Functions
- HAVING
- CASE
- Mathematical Calculations

---

# 📌 SQL Concepts Demonstrated

- SELECT
- WHERE
- GROUP BY
- ORDER BY
- HAVING
- JOIN
- INNER JOIN
- Aggregate Functions
- CASE Statements
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- RANK()
- PARTITION BY
- UNION ALL
- TIMESTAMPDIFF()
- LIMIT

---

# 📊 Key Business Insights

- Identified routes with the highest average delays.
- Calculated average shipment transit times.
- Ranked warehouses based on operational efficiency.
- Compared delayed and on-time shipments.
- Evaluated delivery agent performance using on-time delivery percentages.
- Measured warehouse performance against global averages.
- Identified inefficient logistics routes.
- Analyzed shipment status distribution for operational monitoring.

---

# 💼 Business Value

This project enables logistics managers to:

- Improve delivery performance.
- Reduce shipment delays.
- Optimize transportation routes.
- Evaluate warehouse efficiency.
- Monitor delivery agent productivity.
- Improve customer satisfaction.
- Support data-driven operational decisions.

---

# 📈 Skills Demonstrated

- SQL Programming
- MySQL
- Database Query Optimization
- Data Validation
- Data Analysis
- Business Analytics
- Logistics Analytics
- Supply Chain Analytics
- Window Functions
- CTEs
- Query Writing
- Relational Database Management
- Performance Analysis

---

# 📁 Project Structure

```
DHL-Logistics-Performance-Analysis-SQL/

│
├── Task 1.sql   (Data Validation)
├── Task 2.sql   (Shipment Performance)
├── Task 3.sql   (Route Performance)
├── Task 4.sql   (Warehouse Analysis)
├── Task 5.sql   (Delivery Agent Analysis)
├── Task 6.sql   (Shipment Status Analysis)
├── Task 7.sql   (Route Optimization)
└── README.md
```

---

# 🚀 Future Improvements

- Develop an interactive Power BI dashboard using the SQL database.
- Create SQL stored procedures for automated reporting.
- Implement indexes for improved query performance.
- Add predictive analytics for shipment delay forecasting.
- Integrate real-time logistics tracking data.

---

# 👨‍💻 Author

**Ananya C**

### Skills

- SQL
- MySQL
- Power BI
- Excel
- Python
- Data Analytics
- Business Intelligence

---

## ⭐ If you found this project useful, consider giving it a Star on GitHub!
