<div align="center">

# -- ! Data Digger ! --
### *A Relational Mini E-Commerce Database Built In Pure SQL*

[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![SQL](https://img.shields.io/badge/SQL-DDL%20%26%20DML-00758F?style=for-the-badge&logo=databricks&logoColor=white)](https://www.mysql.com/)
[![Schema](https://img.shields.io/badge/Schema-4%20Relational%20Tables-FF6F00?style=for-the-badge&logo=databricks&logoColor=white)](https://www.mysql.com/)
[![CRUD](https://img.shields.io/badge/Queries-CRUD%20%2B%20Aggregates-9C27B0?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)

<br/>

> *"Every table tells you what happened; a good JOIN tells you why it mattered."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Database Schema](#️-database-schema)
- [🔄 Entity Relationship Workflow](#-entity-relationship-workflow)
- [👤 Table 1 — Customers](#-table-1--customers)
- [🧾 Table 2 — Orders](#-table-2--orders)
- [📦 Table 3 — Products](#-table-3--products)
- [🧩 Table 4 — Order Details](#-table-4--order-details)
- [🛠️ Tech Stack](#️-tech-stack)
- [📈 Results & Insights](#-results--insights)
- [🏆 Advantages](#-advantages)
- [📄 License](#-license)
- [👤 Author](#-author)

---

## 📌 Overview

**Data Digger** is a pure-SQL mini e-commerce database that models the core relationships behind any online store: customers who place orders, orders that contain products, and products tracked by price and stock. The script builds the schema, seeds sample data, and works through a full set of CRUD operations and aggregate queries per table.

This project is designed to:
- Practice **relational schema design** with `PRIMARY KEY` / `FOREIGN KEY` constraints
- Apply **CRUD operations** (`INSERT`, `SELECT`, `UPDATE`, `DELETE`) across four related tables
- Use **aggregate functions** (`MAX`, `MIN`, `AVG`, `SUM`, `COUNT`) to answer business questions
- Practice **filtering, sorting, and grouping** (`WHERE`, `ORDER BY`, `GROUP BY`, `LIMIT`)
- Work with **date arithmetic** (`DATE_SUB`, `CURDATE()`) for recency queries

---

## 🎯 Problem Statement

> **Objective:** Design and query a small but realistic e-commerce database covering customers, orders, products, and the line items that connect them.

You're building the backing database for an online store. It needs to track who your customers are, what they've ordered, what's in your product catalog, and exactly which products went into which order at what quantity and price — then answer common business questions like "what's our total revenue?" and "what are our top-selling products?"

| 📂 Table | 📄 Role | 🔍 Description |
|----------|---------|-----------------|
| `customers` | Parent | Stores customer name, email, and address |
| `orders` | Child of `customers` | One order per row, linked by `customerID` |
| `products` | Independent Catalog | Product name, price, and stock level |
| `order_details` | Child of `orders` + `products` | Line items: quantity and subtotal per product per order |

The goal is to demonstrate **relational database fundamentals** through a complete, runnable SQL script.

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🔑 **Auto-Incrementing Primary Keys** | Every table uses `INT PRIMARY KEY AUTO_INCREMENT` |
| 🔗 **Foreign Key Constraints** | `orders.customerID`, `order_details.orderID`, and `order_details.productID` all reference their parent tables |
| 🌱 **Seed Data Included** | 5+ sample rows inserted into every table before any queries run |
| ✏️ **Full CRUD Coverage** | Insert, select, update, and delete demonstrated on every table |
| 📊 **Aggregate Functions** | `MAX()`, `MIN()`, `AVG()`, `SUM()`, `COUNT()` used across orders, products, and order details |
| 📅 **Date-Based Filtering** | `DATE_SUB(CURDATE(), INTERVAL 30 DAY)` retrieves recent orders |
| 🏆 **Top-N Query** | `GROUP BY` + `ORDER BY ... LIMIT 3` finds the top 3 best-selling products |
| 💰 **Revenue Calculation** | `SUM(subtotal)` across `order_details` computes total store revenue |

---

## 🏗️ Database Schema

```
📦 data-digger/
│
├── 📄 Data_digger.sql        ← Full schema + seed data + queries
│
└── 📄 README.md              ← Project documentation
```

**Tables & Columns:**

```
customers                  orders                    products
──────────                 ──────                    ────────
customerID PK               orderID PK                productID PK
name                         customerID FK → customers  product_name
email                        order_Date                 price
address                      total_amount                stock

                            order_details
                            ─────────────
                            orderDetailID PK
                            orderID FK → orders
                            productID FK → products
                            quantity
                            subtotal
```

---

## 🔄 Entity Relationship Workflow

```
┌────────────┐        1        ┌────────────┐
│ customers  │───────────────▶│   orders    │
└────────────┘        *        └─────┬───────┘
                                      │ 1
                                      │
                                      ▼ *
                              ┌───────────────┐        *        ┌────────────┐
                              │ order_details │◀───────────────│  products   │
                              └───────────────┘        1        └────────────┘
```
One customer → many orders. One order → many order-detail line items. Each line item references exactly one product.

---

## 👤 Table 1 — Customers

Stores basic customer identity information. Every downstream order traces back to a row here.

**Schema:**
```sql
create table customers (
	customerID int primary key auto_increment,
    name varchar(50),
    email varchar(50),
    address varchar(100)
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 5 sample customers | Alice, Bob Smith, Charlie Brown, David Miller, Eve Davis added |
| Q2 | `SELECT * FROM customers` | Returns all 5 customer rows |
| Q3 | Update customer 2's address | Bob Smith's address → `56 New Address` |
| Q4 | Delete customer by ID | `customerID = 4` (David Miller) removed |
| Q5 | Filter by name | Returns Bob Smith's row (post-update address) |

```
customerID | name           | email               | address
1          | Alice          | alice@email.com     | 123 Wonderland Ave
2          | Bob Smith      | bob@email.com        | 56 New Address
3          | Charlie Brown  | charlie@email.com    | 789 Peanut Blvd
5          | Eve Davis      | eve@email.com        | 654 Hacker Way
```

---

## 🧾 Table 2 — Orders

Links each order to a customer via `customerID`, and tracks the order date and total amount.

**Schema:**
```sql
create table orders (
	orderID int primary key auto_increment,
    customerID int,
    order_Date date,
    total_amount decimal (10,2),
    foreign key (customerID) references customers(customerID)
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 5 sample orders | Orders 1–5 added across customers 1–4 |
| Q2 | Orders for `customerID = 1` | Order 1 (₹1300.00, 2026-08-01), Order 3 (₹500.00, 2026-08-03) |
| Q3 | Update order 4's total | ₹9500.00 → ₹6500.00 |
| Q4 | Delete order by ID | Order 5 (customer 4, ₹2600.00) removed |
| Q5 | Orders in the last 30 days | Order 1, Order 2, Order 3 (Order 4 from June falls outside the window) |
| Q6 | `MAX`/`MIN`/`AVG` of `total_amount` | Highest: ₹6500.00 · Lowest: ₹500.00 · Average: ₹2425.00 |

```sql
select max(total_amount) as highest_amount,
	   min(total_amount) as lowest_amount,
       avg(total_amount) as average_amount from orders;
```
```
highest_amount | lowest_amount | average_amount
6500.00        | 500.00        | 2425.00
```

---

## 📦 Table 3 — Products

An independent product catalog with price and stock level, queried and filtered several ways.

**Schema:**
```sql
create table products (
	productID int primary key auto_increment,
    product_name varchar(50),
    price decimal(10,2),
    stock int
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 5 sample products | Mouse, Keyboard, Monitor, USB-C Cable, Laptop Stand added |
| Q2 | All products, sorted by price desc | Monitor → Keyboard → Laptop Stand → Mouse → USB-C Cable |
| Q3 | Update product 5's price | Laptop Stand: ₹1200.00 → ₹1400.00 |
| Q4 | Delete out-of-stock products | Monitor (stock = 0) removed |
| Q5 | Price between ₹500 and ₹2000 | Mouse (₹600), Keyboard (₹1500), Laptop Stand (₹1400) |
| Q6 | `MAX`/`MIN` price | Most Expensive: Keyboard (₹1500.00) · Cheapest: USB-C Cable (₹300.00) |

```sql
select MAX(price) as Most_Expensive,
	   MIN(price) as Most_Cheapest from products;
```
```
Most_Expensive | Most_Cheapest
1500.00        | 300.00
```

---

## 🧩 Table 4 — Order Details

The junction table connecting `orders` and `products`, tracking quantity and subtotal per line item — and where the most interesting aggregate queries live.

**Schema:**
```sql
create table order_details (
	orderDetailID int primary key auto_increment,
    orderID int,
    productID int,
    quantity int,
    subtotal decimal (10,2),
    foreign key (orderID) references orders(orderID),
    foreign key (productID) references products(productID)
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 5 sample line items | 5 rows linking orders 1–4 to products 1, 2, 3, 5 |
| Q2 | Details for `orderDetailID = 3` | orderID 3, productID 1, qty 1, subtotal ₹600.00 |
| Q3 | `SUM(subtotal)` total revenue | ₹12,900.00 |
| Q4 | Top 3 most ordered products | productID 1 (3 units), then productID 2 and productID 3 (1 unit each) |
| Q5 | `COUNT(*)` for `productID = 1` | Sold in 2 separate order-detail rows |

```sql
select productID, sum(quantity) as quantity_sold from order_details
group by productID order by quantity_sold desc limit 3;
```
```
productID | quantity_sold
1         | 3
2         | 1
3         | 1
```

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| 🐬 **MySQL** | 8.0+ | Relational database engine |
| 🗄️ **DDL** | Standard SQL | `CREATE DATABASE`, `CREATE TABLE`, constraints |
| ✏️ **DML** | Standard SQL | `INSERT`, `SELECT`, `UPDATE`, `DELETE` |
| 📊 **Aggregate Functions** | Built-in | `MAX`, `MIN`, `AVG`, `SUM`, `COUNT` |
| 📅 **Date Functions** | Built-in | `CURDATE()`, `DATE_SUB()` |
| 🔗 **Referential Integrity** | Built-in | `FOREIGN KEY` constraints across 3 relationships |

---

## 📈 Results & Insights

After running the full script, the database reflects:

- ✅ **4 Related Tables** — customers, orders, products, order_details, all foreign-key linked
- 👤 **4 Active Customers** remaining after one deletion (David Miller removed)
- 🧾 **Total Order Revenue (orders table)** — average order value of ₹2425.00 across 4 remaining orders
- 💰 **Total Line-Item Revenue (order_details table)** — ₹12,900.00 summed across all subtotals
- 📦 **4 In-Stock Products** remaining after the out-of-stock Monitor was removed
- 🏆 **Best-Selling Product** — productID 1 (Mouse), sold 3 units across 2 separate order lines

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🔗 **Proper Normalization** | Each table has a single responsibility, linked by foreign keys rather than duplicated data |
| ✏️ **Complete CRUD Coverage** | Every table demonstrates all four core operations, not just `SELECT` |
| 📊 **Real Aggregate Use Cases** | Revenue, top-sellers, and price extremes mirror actual business questions |
| 📅 **Practical Date Filtering** | `DATE_SUB`/`CURDATE()` pattern is directly reusable for "recent activity" queries |
| 🎓 **Beginner Friendly** | Clear section-by-section structure makes it easy to follow schema → seed → query |
| 🧪 **Extensible** | New tables (e.g. `reviews`, `categories`) could be added following the same FK pattern |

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
**🛠️ Skills:** SQL · MySQL · Relational Database Design · CRUD Operations · Aggregate Queries

Video Explanation Link:------

</div>

---

<div align="center">

---

*Made with ❤️ and ☕ — Last updated: 08 August, 2026*

</div>
