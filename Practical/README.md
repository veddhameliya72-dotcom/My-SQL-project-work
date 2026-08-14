<div align="center">

# -- ! Campus Core ! --
### *A Relational College Management Database Built In Pure SQL*

[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![SQL](https://img.shields.io/badge/SQL-DDL%20%26%20DML-00758F?style=for-the-badge&logo=databricks&logoColor=white)](https://www.mysql.com/)
[![Schema](https://img.shields.io/badge/Schema-7%20Relational%20Tables-FF6F00?style=for-the-badge&logo=databricks&logoColor=white)](https://www.mysql.com/)
[![Queries](https://img.shields.io/badge/Queries-CRUD%20%2B%20Joins%20%2B%20Window%20Fns-9C27B0?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)

<br/>

> *"A department has courses, courses have students, and somewhere in the JOINs is the whole semester."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Database Schema](#️-database-schema)
- [🔄 Entity Relationship Workflow](#-entity-relationship-workflow)
- [🏛️ Table 1 — Departments](#️-table-1--departments)
- [👨‍🏫 Table 2 — Faculty](#-table-2--faculty)
- [📘 Table 3 — Courses](#-table-3--courses)
- [🎓 Table 4 — Students](#-table-4--students)
- [📝 Table 5 — Enrollments](#-table-5--enrollments)
- [📅 Table 6 — Attendance](#-table-6--attendance)
- [💯 Table 7 — Grades](#-table-7--grades)
- [🧠 Advanced Query Library](#-advanced-query-library)
- [🛠️ Tech Stack](#️-tech-stack)
- [📈 Results & Insights](#-results--insights)
- [🏆 Advantages](#-advantages)
- [📄 License](#-license)
- [👤 Author](#-author)

---

## 📌 Overview

**Campus Core** is a pure-SQL college management database that models the core relationships behind a small institution: departments that house faculty, faculty that teach courses, students who enroll in and attend those courses, and the grades they earn along the way. The script builds the schema across seven interlinked tables, seeds realistic sample data, and works through a full set of CRUD operations plus a large library of analytical queries.

This project is designed to:
- Practice **multi-table relational schema design** with `PRIMARY KEY` / `FOREIGN KEY` constraints across seven tables
- Apply **CRUD operations** (`INSERT`, `SELECT`, `UPDATE`, `DELETE`) on every table
- Use **all four JOIN types** (`INNER`, `LEFT`, `RIGHT`, and a `UNION`-based full outer join) to answer relational questions
- Apply **window functions** (`RANK() OVER`, running/cumulative aggregates via `OVER (PARTITION BY ...)`)
- Use **aggregate functions** (`MAX`, `MIN`, `AVG`, `SUM`, `COUNT`) with `GROUP BY` / `HAVING`
- Work with **string, date, and conditional functions** (`UPPER`, `TRIM`, `COALESCE`, `DATE_FORMAT`, `TIMESTAMPDIFF`, `CASE`)
- Enforce **data integrity** with a composite `UNIQUE` constraint

---

## 🎯 Problem Statement

> **Objective:** Design and query a relational database for a college, covering departments, faculty, courses, students, enrollments, attendance, and grades — then answer common academic-office questions like "who's below 75% attendance?", "what's the average score per course?", and "rank students by total marks."

You're building the backing database for a college's academic records system. It needs to track which department each faculty member and student belongs to, which courses each faculty member teaches, which students are enrolled in which courses, daily attendance status, and the grades/marks earned per course — then support reporting on attendance risk, top performers, course-load, and department headcount.

| 📂 Table | 📄 Role | 🔍 Description |
|----------|---------|-----------------|
| `departments` | Root Parent | Department ID and name |
| `faculty` | Child of `departments` | Faculty contact info, experience, linked by `department_id` |
| `courses` | Child of `faculty` | Course name, taught by one `faculty_id` |
| `students` | Child of `departments` | Student identity, contact, and admission info |
| `enrollments` | Child of `students` + `courses` | Which student enrolled in which course, and when |
| `attendance` | Child of `students` + `courses` | Present/Absent status per student, per course, per date |
| `grades` | Child of `students` + `courses` | Marks obtained and letter grade per student, per course |

The goal is to demonstrate **relational database fundamentals at scale** — more tables, more relationships, and a much deeper query library than a typical CRUD demo.

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🔑 **Primary Keys Everywhere** | Every table has an explicit `INT PRIMARY KEY` |
| 🔗 **Six Foreign Key Relationships** | `faculty→departments`, `courses→faculty`, `students→departments`, `enrollments→students/courses`, `attendance→students/courses`, `grades→students/courses` |
| 🌱 **Seed Data Included** | 4–5 sample rows inserted into every table before any queries run |
| ✏️ **Full CRUD Coverage** | Insert, select, update, and delete demonstrated on every table |
| 🔀 **All Four JOIN Types** | `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and a `UNION`-simulated `FULL OUTER JOIN` |
| 🪟 **Window Functions** | `RANK() OVER (ORDER BY ...)` and cumulative `AVG()`/`SUM() OVER (PARTITION BY ...)` |
| 📊 **Aggregate Functions** | `MAX`, `MIN`, `AVG`, `SUM`, `COUNT` combined with `GROUP BY` / `HAVING` |
| 🧵 **String & Date Functions** | `UPPER()`, `TRIM()`, `COALESCE()`, `DATE_FORMAT()`, `MONTH()`, `TIMESTAMPDIFF()` |
| 🧮 **Conditional Logic** | `CASE WHEN ... THEN ... END` for performance tiers and attendance categories |
| 🔒 **Data Integrity Constraint** | `UNIQUE (student_id, course_id)` prevents duplicate enrollments |
| 🎯 **Subqueries** | Correlated and scalar subqueries (e.g. students scoring above the class average) |

---

## 🏗️ Database Schema

```
📦 campus-core/
│
├── 📄 practical.sql          ← Full schema + seed data + queries
│
└── 📄 README.md              ← Project documentation
```

**Tables & Columns:**

```
departments               faculty                     courses
───────────                ───────                     ───────
department_id PK            faculty_id PK                course_id PK
department_name             name                          course_name
                             email                         faculty_id FK → faculty
                             phone_number
                             department_id FK → departments
                             experience_years

students                   enrollments                attendance
────────                    ───────────                 ──────────
student_id PK                enrollment_id PK             attendance_id PK
name                          student_id FK → students     student_id FK → students
dob                           course_id FK → courses       course_id FK → courses
gender                        enrollment_date               attendance_date
email                                                        status
phone_number
address                     grades
admission_date               ──────
department_id FK → departments  grade_id PK
                              student_id FK → students
                              course_id FK → courses
                              marks_obtained
                              grade
```

---

## 🔄 Entity Relationship Workflow

```
┌──────────────┐     1        ┌───────────┐     1        ┌───────────┐
│ departments  │─────────────▶│  faculty   │─────────────▶│  courses  │
└──────┬───────┘     *        └────────────┘     *        └─────┬─────┘
       │ 1                                                       │
       │                                                         │
       ▼ *                                                       │
┌──────────────┐                                                 │
│   students   │◀────────────────────────────────────────────────┤
└──────┬───────┘                     enrollments / attendance / grades
       │                                        (many-to-many via junctions)
       ▼
┌────────────────────────────┬────────────────────────────┬────────────────────────────┐
│        enrollments         │         attendance          │           grades           │
└────────────────────────────┴────────────────────────────┴────────────────────────────┘
```
One department → many faculty and many students. One faculty member → many courses. Students connect to courses through three parallel junction tables: `enrollments` (who's registered), `attendance` (daily presence), and `grades` (marks earned).

---

## 🏛️ Table 1 — Departments

The root of the schema — every faculty member and student traces back to a department here.

**Schema:**
```sql
create table departments (
    department_id int primary key,
    department_name varchar(50) not null
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 5 sample departments | Computer Science, IT, Electronics, Mechanical, Civil Engineering added |
| Q2 | `SELECT * FROM departments` | Returns all 5 department rows |
| Q3 | Rename department 1 | Computer Science → `Computer Engineering` |
| Q4 | Delete department by ID | `department_id = 5` (Civil Engineering) removed |

```
department_id | department_name
1              | Computer Engineering
2              | Information Technology
3              | Electronics
4              | Mechanical
```

---

## 👨‍🏫 Table 2 — Faculty

Faculty contact details and experience, linked to their department via `department_id`.

**Schema:**
```sql
create table faculty (
    faculty_id int primary key,
    name varchar(50) not null,
    email varchar(50) not null,
    phone_number varchar(10) not null,
    department_id int not null,
    experience_years int not null default 0,
    foreign key (department_id) references departments(department_id)
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 5 sample faculty | Alice Johnson, Bob Smith, Carol Brown, David Wilson, Emma Davis added |
| Q2 | `SELECT * FROM faculty` | Returns all 5 faculty rows |
| Q3 | Update faculty 1's contact info | Alice Johnson's email/phone updated |
| Q4 | Delete faculty by ID | `faculty_id = 5` (Emma Davis) removed |

```
faculty_id | name          | department_id | experience_years
1          | Alice Johnson | 1             | 6
2          | Bob Smith     | 2             | 4
3          | Carol Brown   | 3             | 8
4          | David Wilson  | 4             | 3
```

---

## 📘 Table 3 — Courses

Each course belongs to exactly one faculty member.

**Schema:**
```sql
create table courses (
    course_id int primary key,
    course_name varchar(50) not null,
    faculty_id int not null,
    foreign key (faculty_id) references faculty(faculty_id)
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 4 sample courses | Database Management, Web Development, Digital Electronics, Engineering Mechanics added |
| Q2 | `SELECT * FROM courses` | Returns all 4 course rows |
| Q3 | Rename course 101 | Database Management → `Advanced Database Management` |

```
course_id | course_name                    | faculty_id
101       | Advanced Database Management   | 1
102       | Web Development                | 2
103       | Digital Electronics             | 3
104       | Engineering Mechanics           | 4
```

---

## 🎓 Table 4 — Students

Core student identity, contact, and admission records.

**Schema:**
```sql
create table students (
    student_id int primary key,
    name varchar(50) not null,
    dob date not null,
    gender varchar(10) not null,
    email varchar(50) not null,
    phone_number varchar(10) not null,
    address varchar(100) not null,
    admission_date date not null,
    department_id int not null,
    foreign key (department_id) references departments(department_id)
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 5 sample students | Rahul Shah, Priya Patel, Aarav Mehta, Diya Desai, Krish Joshi added |
| Q2 | `SELECT * FROM students` | Returns all 5 student rows |
| Q3 | Update student 1's contact info | Rahul Shah's email, phone, and address updated |
| Q4 | Delete student by ID | `student_id = 5` (Krish Joshi) removed |

```
student_id | name         | department_id | admission_date
1          | Rahul Shah   | 1             | 2023-07-01
2          | Priya Patel  | 2             | 2023-07-01
3          | Aarav Mehta  | 1             | 2022-07-01
4          | Diya Desai   | 3             | 2023-07-01
```

---

## 📝 Table 5 — Enrollments

Junction table linking students to the courses they've registered for.

**Schema:**
```sql
create table enrollments (
    enrollment_id int primary key,
    student_id int not null,
    course_id int not null,
    enrollment_date date not null,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 4 sample enrollments | Student 1 → courses 101 & 102, student 2 → course 102, student 3 → course 101 |
| Q2 | `SELECT * FROM enrollments` | Returns all 4 enrollment rows |
| Q3 | Update enrollment 1's date | `2023-07-10` → `2023-08-01` |
| Q4 | Add uniqueness constraint | `UNIQUE (student_id, course_id)` — blocks duplicate enrollments |

```
enrollment_id | student_id | course_id | enrollment_date
1             | 1          | 101       | 2023-08-01
2             | 1          | 102       | 2023-07-10
3             | 2          | 102       | 2023-07-11
4             | 3          | 101       | 2022-07-10
```

---

## 📅 Table 6 — Attendance

Daily present/absent status per student, per course.

**Schema:**
```sql
create table attendance (
    attendance_id int primary key,
    student_id int not null,
    course_id int not null,
    attendance_date date not null,
    status varchar(10) not null,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 4 sample attendance records | Rows for students 1, 2, 3 across courses 101/102 |
| Q2 | `SELECT * FROM attendance` | Returns all 4 attendance rows |
| Q3 | Correct a status | `attendance_id = 2`: Absent → `Present` |

```
attendance_id | student_id | course_id | attendance_date | status
1             | 1          | 101       | 2023-08-01       | Present
2             | 1          | 102       | 2023-08-01       | Present
3             | 2          | 102       | 2023-08-01       | Present
4             | 3          | 101       | 2023-08-01       | Present
```

---

## 💯 Table 7 — Grades

Marks obtained and letter grade per student, per course.

**Schema:**
```sql
create table grades (
    grade_id int primary key,
    student_id int not null,
    course_id int not null,
    marks_obtained int not null,
    grade varchar(2) not null,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);
```

**Queries & Sample Output:**

| # | Query | Result |
|---|-------|--------|
| Q1 | Insert 4 sample grade records | Rows for students 1, 2, 3 across courses 101/102 |
| Q2 | `SELECT * FROM grades` | Returns all 4 grade rows |
| Q3 | Correct a grade | `grade_id = 1`: 85/`A` → `88`/`A` |

```
grade_id | student_id | course_id | marks_obtained | grade
1        | 1          | 101       | 88              | A
2        | 1          | 102       | 72              | B
3        | 2          | 102       | 91              | A+
4        | 3          | 101       | 68              | B
```

---

## 🧠 Advanced Query Library

Beyond per-table CRUD, the script answers 20+ real academic-office questions, grouped by technique.

### 🔀 Joins & Relationships

| Query | What It Answers |
|-------|------------------|
| Students in Computer Science dept | `JOIN` students → departments, filtered by name |
| Faculty ↔ courses they teach | `JOIN` faculty → courses |
| Students with department info | `INNER JOIN` students → departments |
| Students with no enrollments | `LEFT JOIN` students → enrollments, `WHERE enrollment_id IS NULL` |
| Courses with no faculty assigned | `RIGHT JOIN` faculty → courses, `WHERE faculty_id IS NULL` |
| Students without grades | Simulated `FULL OUTER JOIN` via `LEFT JOIN` + `UNION` |

### 📊 Aggregation & Grouping

| Query | What It Answers |
|-------|------------------|
| Top 10 highest-scoring students | `ORDER BY marks_obtained DESC LIMIT 10` |
| Students below 75% attendance | `GROUP BY` + `HAVING attendance_pct < 75` |
| Student count per department | `LEFT JOIN` + `GROUP BY department_id` |
| Average marks per course | `GROUP BY course_id`, `AVG(marks_obtained)` |
| Average attendance across all records | `AVG(status = 'Present') * 100` |
| Max/min marks per course | `GROUP BY course_id`, `MAX()`/`MIN()` |
| Students who missed 10+ classes | `GROUP BY` + `HAVING missed_classes > 10` |

### 🪟 Window Functions

| Query | What It Answers |
|-------|------------------|
| Rank students by total marks | `RANK() OVER (ORDER BY SUM(marks_obtained) DESC)` |
| Cumulative attendance % per course | `AVG(...) OVER (PARTITION BY course_id ORDER BY attendance_date)` |
| Running total of monthly enrollments | `SUM(COUNT(...)) OVER (ORDER BY month)` |

### 🧵 String & Date Functions

| Query | What It Answers |
|-------|------------------|
| Extract month from attendance date | `MONTH(attendance_date)` |
| Years since admission | `TIMESTAMPDIFF(YEAR, admission_date, CURDATE())` |
| Format date as DD-MM-YYYY | `DATE_FORMAT(attendance_date, '%d-%m-%Y')` |
| Uppercase faculty names | `UPPER(name)` |
| Trim whitespace from student names | `TRIM(name)` |
| Replace NULL emails | `COALESCE(email, 'Email Not Provided')` |

### 🧮 Subqueries & Conditional Logic

| Query | What It Answers |
|-------|------------------|
| Students above the class average | Scalar subquery: `marks_obtained > (SELECT AVG(marks_obtained) FROM grades)` |
| Courses taught by experienced faculty | `WHERE experience_years >= 5` |
| Performance tier per student | `CASE` → Excellent / Good / Needs Improvement |
| Attendance category per student | `CASE` → Regular / Irregular / Defaulter |

### 🔒 Constraints

| Query | What It Answers |
|-------|------------------|
| Prevent duplicate enrollments | `ALTER TABLE enrollments ADD CONSTRAINT UNIQUE (student_id, course_id)` |

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| 🐬 **MySQL** | 8.0+ | Relational database engine |
| 🗄️ **DDL** | Standard SQL | `CREATE DATABASE`, `CREATE TABLE`, `ALTER TABLE`, constraints |
| ✏️ **DML** | Standard SQL | `INSERT`, `SELECT`, `UPDATE`, `DELETE` |
| 🔀 **Joins** | Built-in | `INNER`, `LEFT`, `RIGHT`, `UNION`-based full outer join |
| 🪟 **Window Functions** | Built-in | `RANK() OVER`, `PARTITION BY`, running aggregates |
| 📊 **Aggregate Functions** | Built-in | `MAX`, `MIN`, `AVG`, `SUM`, `COUNT` |
| 📅 **Date Functions** | Built-in | `CURDATE()`, `MONTH()`, `DATE_FORMAT()`, `TIMESTAMPDIFF()` |
| 🧵 **String Functions** | Built-in | `UPPER()`, `TRIM()`, `COALESCE()` |
| 🔗 **Referential Integrity** | Built-in | `FOREIGN KEY` constraints across 6 relationships + 1 `UNIQUE` constraint |

---

## 📈 Results & Insights

After running the full script, the database reflects:

- ✅ **7 Related Tables** — departments, faculty, courses, students, enrollments, attendance, grades, all foreign-key linked
- 🏛️ **4 Active Departments** remaining after one deletion (Civil Engineering removed)
- 👨‍🏫 **4 Active Faculty** remaining after one deletion (Emma Davis removed)
- 🎓 **4 Active Students** remaining after one deletion (Krish Joshi removed)
- 📘 **4 Courses**, each linked to exactly one faculty member
- 📝 **4 Enrollments**, now protected by a `UNIQUE (student_id, course_id)` constraint
- 💯 **Top Performer** — Priya Patel scores highest at 91 marks (`A+`) in Web Development
- 🪟 **Ranking & Cumulative Analytics** — window functions surface student rank and running enrollment/attendance trends without extra subqueries

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🔗 **Deep Normalization** | Seven single-responsibility tables linked by foreign keys, with three parallel junction tables (enrollments, attendance, grades) instead of one bloated table |
| ✏️ **Complete CRUD Coverage** | Every table demonstrates all four core operations, not just `SELECT` |
| 🔀 **Every JOIN Type Covered** | INNER, LEFT, RIGHT, and simulated FULL OUTER all appear with realistic use cases |
| 🪟 **Real Window Function Use** | Ranking and running totals mirror actual reporting/dashboard needs |
| 📊 **Real Aggregate Use Cases** | Attendance risk, top performers, and department headcount mirror actual academic-office questions |
| 🎓 **Beginner-to-Intermediate Friendly** | Structure escalates from simple CRUD to joins, subqueries, and window functions in one file |
| 🧪 **Extensible** | New tables (e.g. `fees`, `hostel`, `library_loans`) could be added following the same FK pattern |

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
**🛠️ Skills:** SQL · MySQL · Relational Database Design · Joins · Window Functions · CRUD Operations

Video Explanation Link:------

</div>

---

<div align="center">

---

*Made with ❤️ and ☕ — Last updated: 14 August, 2026*

</div>
