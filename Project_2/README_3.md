<div align="center">

# -- ! Query Forge ! --
### *A Relational Sales & HR Analytics Database Built In Pure SQL*

[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![SQL](https://img.shields.io/badge/SQL-DDL%20%26%20DML-00758F?style=for-the-badge&logo=databricks&logoColor=white)](https://www.mysql.com/)
[![Schema](https://img.shields.io/badge/Schema-3%20Relational%20Tables-FF6F00?style=for-the-badge&logo=databricks&logoColor=white)](https://www.mysql.com/)
[![Queries](https://img.shields.io/badge/Queries-Joins%20%2B%20Window%20Fns%20%2B%20CASE-9C27B0?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)

<br/>

> *"The tables hold the facts; the JOINs and window functions turn them into a story."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Database Schema](#️-database-schema)
- [🔄 Entity Relationship Workflow](#-entity-relationship-workflow)
- [🧑‍💼 Table 1 — Customers](#-table-1--customers)
- [🧾 Table 2 — Orders](#-table-2--orders)
- [👔 Table 3 — Employees](#-table-3--employees)
- [🧠 Query Library](#-query-library)
- [🛠️ Tech Stack](#️-tech-stack)
- [📈 Results & Insights](#-results--insights)
- [🏆 Advantages](#-advantages)
- [📄 License](#-license)
- [👤 Author](#-author)

---

## 📌 Overview

**Query Forge** is a pure-SQL analytics project built on a compact three-table dataset: customers, the orders they've placed, and an independent employee roster. Rather than walking through per-table CRUD, the project leans entirely into the **querying layer** — every join type, subqueries against aggregates, date and string transformations, window functions, and conditional (`CASE`) categorization, all run against the same seed data.

This project is designed to:
- Model a simple **one-to-many relationship** (`customers` → `orders`) alongside an **independent table** (`employees`)
- Practice **all four JOIN types** (`INNER`, `LEFT`, `RIGHT`, and a `UNION`-based full outer join)
- Use **correlated subqueries and `CROSS JOIN`** to compare rows against aggregate benchmarks (average order value, average salary)
- Apply **date functions** (`EXTRACT`, `DATEDIFF`, `DATE_FORMAT`) for reporting-style date handling
- Apply **string functions** (`CONCAT`, `REPLACE`, `UPPER`, `LOWER`, `TRIM`) for data cleaning and display
- Use **window functions** (`SUM() OVER`, `RANK() OVER`) for running totals and rankings
- Use **`CASE` expressions** to bucket rows into business-meaningful categories (discount tiers, salary bands)

---

## 🎯 Problem Statement

> **Objective:** Given a small sales dataset (customers + orders) and a separate HR dataset (employees), answer common business and reporting questions using nothing but SQL's querying toolkit — joins, subqueries, window functions, and conditional logic.

You're handed a lightweight sales database and asked to report on which customers spend the most, which employees are top earners, how order value accumulates over time, and how to reformat raw fields (names, dates, emails) for clean reporting output — without adding a single new table.

| 📂 Table | 📄 Role | 🔍 Description |
|----------|---------|-----------------|
| `customers` | Parent | Customer identity, contact, and registration date |
| `orders` | Child of `customers` | One order per row, linked by `customerid`, with date and total amount |
| `employees` | Independent | HR roster with department, hire date, and salary |

The goal is to demonstrate **query fluency** — the same handful of tables answered through a wide variety of SQL techniques.

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🔑 **Primary Keys** | Every table uses an explicit `INT PRIMARY KEY` |
| 🔗 **One Foreign Key Relationship** | `orders.customerid` references `customers.customerid` |
| 🌱 **Seed Data Included** | 5 sample rows inserted into every table |
| 🔀 **All Four JOIN Types** | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and a `UNION`-simulated `FULL OUTER JOIN` |
| 🎯 **Subquery + CROSS JOIN Benchmarking** | Customers above average order value; employees above average salary |
| 📅 **Date Functions** | `EXTRACT(YEAR/MONTH FROM ...)`, `DATEDIFF()`, `DATE_FORMAT()` |
| 🧵 **String Functions** | `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()` |
| 🪟 **Window Functions** | `SUM() OVER (ORDER BY ...)` running total, `RANK() OVER (ORDER BY ...)` |
| 🧮 **Conditional Logic** | `CASE WHEN ... THEN ... END` for discount tiers and salary bands |

---

## 🏗️ Database Schema

```
📦 query-forge/
│
├── 📄 Project_2.sql          ← Full schema + seed data + queries
│
└── 📄 README.md              ← Project documentation
```

**Tables & Columns:**

```
customers                    orders                      employees
──────────                   ──────                       ─────────
customerid PK                 orderid PK                    employeeid PK
firstname                     customerid FK → customers      firstname
lastname                      orderdate                      lastname
email                         totalamount                    department
registrationdate                                             hiredate
                                                              salary
```

---

## 🔄 Entity Relationship Workflow

```
┌────────────┐        1        ┌────────────┐
│ customers  │───────────────▶│   orders    │
└────────────┘        *        └────────────┘

┌────────────┐
│ employees  │   (independent — no FK to customers/orders)
└────────────┘
```
One customer → many orders. `employees` sits apart from the sales tables entirely, joined against itself via a `CROSS JOIN` to its own average for benchmarking.

---

## 🧑‍💼 Table 1 — Customers

Customer identity, contact info, and registration date — the anchor for every order.

**Schema:**
```sql
create table customers (
    customerid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    registrationdate date
);
```

**Seed Data:**

```
customerid | firstname | lastname | email                     | registrationdate
1          | amit      | sharma   | amit.sharma@email.com     | 2022-03-15
2          | priya     | patel    | priya.patel@email.com     | 2021-11-02
3          | rahul     | verma    | rahul.verma@email.com     | 2023-01-10
4          | sneha     | gupta    | sneha.gupta@email.com     | 2023-05-20
5          | vikram    | singh    | vikram.singh@email.com    | 2023-08-05
```

---

## 🧾 Table 2 — Orders

Each order belongs to exactly one customer and carries a date and total amount.

**Schema:**
```sql
create table orders (
    orderid int primary key,
    customerid int,
    orderdate date,
    totalamount decimal(10, 2),
    foreign key (customerid) references customers(customerid)
);
```

**Seed Data:**

```
orderid | customerid | orderdate  | totalamount
101     | 1          | 2023-07-01 | 150.50
102     | 2          | 2023-07-03 | 200.75
103     | 3          | 2023-07-10 | 1200.00
104     | 4          | 2023-07-15 | 600.00
105     | 1          | 2023-07-20 | 50.00
```

---

## 👔 Table 3 — Employees

An independent HR roster — no relationship to customers or orders, used purely for salary analytics.

**Schema:**
```sql
create table employees (
    employeeid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    department varchar(50),
    hiredate date,
    salary decimal(10, 2)
);
```

**Seed Data:**

```
employeeid | firstname | lastname | department | hiredate   | salary
1          | kiran     | kumar    | sales      | 2020-01-15 | 50000.00
2          | pooja     | sharma   | hr         | 2021-03-20 | 55000.00
3          | rohan     | mehta    | it         | 2019-06-10 | 75000.00
4          | neha      | joshi    | marketing  | 2022-02-01 | 45000.00
5          | arjun     | reddy    | finance    | 2018-11-15 | 65000.00
```

---

## 🧠 Query Library

Every query in this project runs against the seed data above — no schema changes, just increasingly advanced reads.

### 🔀 Joins

| # | Query | What It Answers |
|---|-------|------------------|
| Q1 | `INNER JOIN` orders → customers | All orders paired with their customer details |
| Q2 | `LEFT JOIN` customers → orders | Every customer, with order details where they exist (all 5 customers have orders, so no NULL rows here) |
| Q3 | `RIGHT JOIN` customers → orders | Every order, matched back to its customer |
| Q4 | `LEFT JOIN` + `RIGHT JOIN` via `UNION` | Simulated `FULL OUTER JOIN` — all customers and all orders, matched or not |

### 🎯 Subqueries & Benchmarking

| # | Query | Result |
|---|-------|--------|
| Q5 | Customers whose order total exceeds the average order amount (avg = ₹440.25) | Rahul Verma — Order 103, ₹1200.00 · Sneha Gupta — Order 104, ₹600.00 |
| Q6 | Employees earning above the average salary (avg = ₹58,000) via `CROSS JOIN` | Rohan Mehta — ₹75,000.00 · Arjun Reddy — ₹65,000.00 |

### 📅 Date Functions

| # | Query | Technique |
|---|-------|-----------|
| Q7 | Extract year and month from `orderdate` | `EXTRACT(YEAR FROM ...)`, `EXTRACT(MONTH FROM ...)` |
| Q8 | Days between `orderdate` and today | `DATEDIFF(CURRENT_DATE, orderdate)` |
| Q9 | Format `orderdate` as `dd-mmm-yy` | `DATE_FORMAT(orderdate, '%d-%b-%y')` |

### 🧵 String Functions

| # | Query | Technique |
|---|-------|-----------|
| Q10 | Build full name from first + last | `CONCAT(firstname, ' ', lastname)` |
| Q11 | Replace `'amit'` with `'amitabh'` in first names | `REPLACE(firstname, 'amit', 'amitabh')` |
| Q12 | Uppercase first name, lowercase last name | `UPPER()`, `LOWER()` |
| Q13 | Trim whitespace from email | `TRIM(email)` |

### 🪟 Window Functions

| # | Query | Result |
|---|-------|--------|
| Q14 | Running total of `totalamount`, ordered by date | 150.50 → 351.25 → 1551.25 → 2151.25 → 2201.25 |
| Q15 | Rank orders by `totalamount` descending | 1) Order 103 (₹1200.00) · 2) Order 104 (₹600.00) · 3) Order 102 (₹200.75) · 4) Order 101 (₹150.50) · 5) Order 105 (₹50.00) |

### 🧮 Conditional Logic

| # | Query | Result |
|---|-------|--------|
| Q16 | Discount tier by order total | Order 103 (₹1200) → `10% off` · Order 104 (₹600) → `5% off` · Orders 101, 102, 105 → `no discount` |
| Q17 | Salary band by employee | Rohan (₹75k), Arjun (₹65k) → `high` · Kiran (₹50k), Pooja (₹55k) → `medium` · Neha (₹45k) → `low` |

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| 🐬 **MySQL** | 8.0+ | Relational database engine |
| 🗄️ **DDL** | Standard SQL | `CREATE DATABASE`, `CREATE TABLE`, constraints |
| ✏️ **DML** | Standard SQL | `INSERT`, `SELECT` |
| 🔀 **Joins** | Built-in | `INNER`, `LEFT`, `RIGHT`, `UNION`-based full outer join, `CROSS JOIN` |
| 🪟 **Window Functions** | Built-in | `SUM() OVER`, `RANK() OVER` |
| 📅 **Date Functions** | Built-in | `EXTRACT()`, `DATEDIFF()`, `DATE_FORMAT()`, `CURRENT_DATE` |
| 🧵 **String Functions** | Built-in | `CONCAT()`, `REPLACE()`, `UPPER()`, `LOWER()`, `TRIM()` |
| 🧮 **Conditional Logic** | Built-in | `CASE WHEN ... THEN ... END` |

---

## 📈 Results & Insights

Running the full query set against the seed data surfaces:

- ✅ **3 Tables** — customers and orders foreign-key linked, employees standalone
- 💰 **Average Order Value** — ₹440.25, with 2 of 5 orders exceeding it (Orders 103 and 104)
- 🏆 **Top Order** — Order 103 (Rahul Verma), ₹1,200.00 — the only order eligible for the 10% discount tier
- 💵 **Average Salary** — ₹58,000, with Rohan Mehta and Arjun Reddy the only employees above it
- 📊 **Salary Spread** — 2 employees `high`, 2 `medium`, 1 `low`
- 📈 **Running Total** — order totals accumulate from ₹150.50 up to ₹2,201.25 by the last order chronologically

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🎯 **Query-First Design** | Minimal schema, maximum querying technique — ideal for practicing SQL syntax rather than schema modeling |
| 🔀 **Every JOIN Type Covered** | INNER, LEFT, RIGHT, and simulated FULL OUTER all appear with realistic use cases |
| 🪟 **Real Window Function Use** | Running totals and rankings mirror real reporting/dashboard needs |
| 🧵 **Practical Data Cleaning** | `TRIM`, `REPLACE`, `UPPER`/`LOWER` mirror real-world messy-data cleanup |
| 🎓 **Beginner Friendly** | Small dataset makes it easy to hand-verify every query's output |
| 🧪 **Extensible** | Additional tables (e.g. `products`, `order_items`) could be layered on to turn this into a full sales schema |

---

## 📄 License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for full details.

```
MIT License — Free to use, modify, and distribute with attribution.
```

---

## 👤 Author

<div align="center">

### Ved Dhameliya

[![GitHub](https://img.shields.io/badge/GitHub-yourhandle-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/isamaliya16)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/ayush-isamaliya-686533312/)

> *"A well-designed schema is half the application — the queries just ask it questions."*

**🎓 Role:** Junior Python Developer | Programming Enthusiast \
**📍 Location:** India\
**🛠️ Skills:** SQL · MySQL · Joins · Window Functions · Subqueries · Data Cleaning

Video Explanation Link:------

</div>

---

<div align="center">

---

*Made with ❤️ and ☕ — Last updated: 17 August, 2026*

</div>
