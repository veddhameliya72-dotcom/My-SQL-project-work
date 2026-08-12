<div align="center">

# -- ! University Records System ! --
### *A 5-Table Relational Database With Joins, Subqueries & Window Functions*

[![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![SQL](https://img.shields.io/badge/SQL-DDL%20%26%20DML-00758F?style=for-the-badge&logo=databricks&logoColor=white)](https://www.mysql.com/)
[![Joins](https://img.shields.io/badge/Queries-INNER%2FLEFT%20JOIN-FF6F00?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Window](https://img.shields.io/badge/Advanced-Window%20Functions-9C27B0?style=for-the-badge&logo=mysql&logoColor=white)](https://www.mysql.com/)

<br/>

> *"Five tables, one story: who's enrolled in what, taught by whom, in which department."*

</div>

---

## 📋 Table of Contents

- [📌 Overview](#-overview)
- [🎯 Problem Statement](#-problem-statement)
- [✨ Key Features](#-key-features)
- [🏗️ Database Schema](#️-database-schema)
- [🔄 Entity Relationship Workflow](#-entity-relationship-workflow)
- [🏛️ Table Setup — Departments, Students, Courses, Instructors, Enrollments](#️-table-setup--departments-students-courses-instructors-enrollments)
- [🔎 Q2–Q9 — Filtering, Joins & Aggregates](#-q2q9--filtering-joins--aggregates)
- [🔗 Q10–Q12 — Join Types & Subqueries](#-q10q12--join-types--subqueries)
- [🧮 Q13–Q16 — Functions, Window Functions & CASE Logic](#-q13q16--functions-window-functions--case-logic)
- [🛠️ Tech Stack](#️-tech-stack)
- [📈 Results & Insights](#-results--insights)
- [🏆 Advantages](#-advantages)
- [📄 License](#-license)
- [👤 Author](#-author)

---

## 📌 Overview

**University Records System** (`Final_project.sql`) is a 5-table relational database modeling a small university: departments, students, courses, instructors, and the enrollments that connect students to courses. Beyond basic CRUD, the script works through 15 analytical queries covering joins, subqueries, aggregation, date functions, string functions, a window function, and conditional labeling.

This project is designed to:
- Practice **multi-table relational design** with departments as the shared parent of both courses and instructors
- Apply **INNER JOIN vs. LEFT JOIN** semantics on the same student/course relationship
- Use **`GROUP BY` + `HAVING`** to filter aggregated results, not raw rows
- Write a **correlated-style subquery** to find students in high-enrollment courses
- Use a **window function** (`COUNT(*) OVER (ORDER BY ...)`) to compute a running total
- Apply **`CASE WHEN`** logic combined with date arithmetic to label students

---

## 🎯 Problem Statement

> **Objective:** Model a university's academic records and answer administrative questions spanning enrollment trends, department staffing, and course popularity.

Given five interlinked tables — departments, students, courses, instructors, and enrollments — the script must answer questions like: which students enrolled recently, which courses are oversubscribed, which students share two specific courses, what's the average course load, who's the highest-paid instructor in a department, and how long has each student been enrolled?

| 📂 Table | 📄 Role | 🔍 Description |
|----------|---------|-----------------|
| `Departments` | Root Parent | 6 academic departments |
| `Students` | Independent | 10 students with contact info and enrollment date |
| `Courses` | Child of `Departments` | 12 courses, each tied to one department |
| `Instructors` | Child of `Departments` | 11 instructors, each tied to one department |
| `Enrollments` | Child of `Students` + `Courses` | 15 (→14 after a delete) student-course links |

The goal is to demonstrate **intermediate-to-advanced SQL**: joins across 3+ tables, aggregation with filtering, subqueries, and a window function, all in one coherent schema.

---

## ✨ Key Features

| Feature | Description |
|--------|-------------|
| 🏛️ **Two Independent Child Relationships** | Both `Courses` and `Instructors` reference `Departments`, modeling staffing and curriculum separately |
| 🔗 **Many-to-Many via Junction Table** | `Enrollments` connects `Students` and `Courses` in a classic many-to-many pattern |
| 🔎 **`HAVING` After `GROUP BY`** | Filters courses by student count and students by distinct-course count, not by row-level `WHERE` |
| 🧩 **Set-Style Logic (AND vs. OR)** | Q5 finds students in *both* two courses; Q6 finds students in *either* — same join, different aggregation |
| 🔗 **INNER JOIN vs. LEFT JOIN Comparison** | Q10/Q11 run the identical join on the same data to show the semantic difference directly |
| 🧮 **Subquery-Filtered Join** | Q12 filters enrollments to courses passing a `HAVING COUNT(...) > 10` subquery |
| 🗓️ **Date & String Functions** | `YEAR()`, `CONCAT()`, and `DATE_SUB(CURDATE(), INTERVAL ...)` all in use |
| 📊 **Window Function** | `COUNT(*) OVER (ORDER BY EnrollmentDate, Enrollment_ID)` computes a running enrollment total |
| 🏷️ **Conditional Labeling** | `CASE WHEN` classifies every student as Senior or Junior based on enrollment age |

---

## 🏗️ Database Schema

```
📦 university-records-system/
│
├── 📄 Final_project.sql      ← Full schema + seed data + 15 analytical queries
│
└── 📄 README.md              ← Project documentation
```

**Tables & Columns:**

```
Departments                Students                    Instructors
────────────                ────────                    ───────────
Department_ID PK            Student_ID PK                Instructor_ID PK
Department_name             First_name / Last_name        First_name / Last_name
                             Email                         Email
                             BirthDate                     Department_ID FK → Departments
                             EnrollmentDate                Salary

Courses                    Enrollments
───────                    ───────────
Course_ID PK                Enrollment_ID PK
Course_name                 Student_ID FK → Students
Department_ID FK            Course_ID FK → Courses
Credits                     EnrollmentDate
```

---

## 🔄 Entity Relationship Workflow

```
                    ┌──────────────┐
                    │ Departments  │
                    └──────┬───────┘
                1 │        │ 1
                   ▼        ▼
           ┌─────────┐  ┌─────────────┐
           │ Courses │  │ Instructors │
           └────┬────┘  └─────────────┘
              * │
                ▼ *
         ┌───────────────┐        *        ┌──────────┐
         │  Enrollments  │◀───────────────│ Students  │
         └───────────────┘        1        └──────────┘
```
One department staffs many instructors and offers many courses. One student enrolls in many courses through the `Enrollments` junction table.

---

## 🏛️ Table Setup — Departments, Students, Courses, Instructors, Enrollments

All five tables are created with `PRIMARY KEY` constraints (and `FOREIGN KEY`s where relational), seeded with realistic data, read back with `LIMIT 5`, and each given one `UPDATE` demonstration.

**Sample Output (after every table's `UPDATE`):**
```
-- Departments: Department_ID 1 renamed
1 | Computer Engineering
2 | Information Technology
3 | Electronics
4 | Mechanical Engineering
5 | Civil Engineering
6 | Mathematics

-- Students: Student_ID 1's last name changed
1 | Rahul | Sharma | rahul.shah@univ.com | 2005-03-15 | 2022-07-01

-- Courses: Course_ID 101 renamed
101 | Advanced SQL | Department_ID 1 | Credits 3

-- Instructors: Instructor_ID 1's last name changed
1 | Alice | Smith | alice.johnson@univ.com | Department 1 | Salary 65000.00

-- Enrollments: Enrollment_ID 1 moved to Course_ID 103, Enrollment_ID 15 deleted
1 | Student 1 | Course 103 | 2022-08-01     (14 rows remain, down from 15)
```

---

## 🔎 Q2–Q9 — Filtering, Joins & Aggregates

| # | Question | Result |
|---|----------|--------|
| Q2 | Students who enrolled after 2022 | **0 rows** — every student's `EnrollmentDate` falls in 2021 or 2022 |
| Q3 | Courses in the Mathematics department (limit 5) | Calculus, Linear Algebra |
| Q4 | Courses with more than 5 enrolled students | **0 rows** — the busiest course (`Python Programming`, ID 103) has only 3 enrollments |
| Q5 | Students enrolled in *both* Advanced SQL and Data Structures | **0 rows** — no student overlaps both courses in this dataset |
| Q6 | Students enrolled in *either* course | Rahul Sharma, Priya Patel |
| Q7 | Average credits across all courses | **3.5** |
| Q8 | Highest instructor salary in Computer Engineering | **₹70,000.00** (Emily Smith) |
| Q9 | Distinct student count per department | CS Eng: 2 · IT: 4 · Electronics: 3 · Mechanical: 2 · Civil: 2 |

```sql
SELECT AVG(Credits) AS AverageCredits FROM Courses;
```
```
AverageCredits
3.5
```

> **Note:** Q2, Q4, and Q5 legitimately return empty result sets against this particular seed data — a good reminder that a correct query isn't always a query with rows in the output.

---

## 🔗 Q10–Q12 — Join Types & Subqueries

**Q10 (INNER JOIN)** returns only students who have at least one enrollment — 14 rows, one per enrollment:
```
Student_ID | First_name | Last_name | Course_ID | Course_name
1          | Rahul      | Sharma    | 103       | Python Programming
1          | Rahul      | Sharma    | 102       | Data Structures
2          | Priya      | Patel     | 102       | Data Structures
...
10         | Mira       | Joshi     | 110       | Environmental Engineering
```

**Q11 (LEFT JOIN)** uses the identical join logic but preserves every student — since all 10 students in this dataset have at least one enrollment, the result set matches Q10's 14 rows exactly, but the query would still include unenrolled students as `NULL`-course rows if any existed.

**Q12 (Subquery)** looks for students in courses with more than 10 enrollments:
```sql
WHERE e.Course_ID IN (
    SELECT Course_ID FROM Enrollments
    GROUP BY Course_ID HAVING COUNT(Student_ID) > 10
)
```
Result: **0 rows** — the most popular course (`Python Programming`) tops out at 3 enrollments, well under the threshold.

---

## 🧮 Q13–Q16 — Functions, Window Functions & CASE Logic

**Q13 — Extract enrollment year:**
```
Student_ID | EnrollmentDate | EnrollmentYear
1          | 2022-07-01     | 2022
2          | 2021-07-15     | 2021
3          | 2022-07-05     | 2022
```

**Q14 — Concatenate instructor names:**
```
Instructor_ID | InstructorName
1             | Alice Smith
2             | Bob Lee
3             | Michael Brown
```

**Q15 — Running total via window function**, ordered by enrollment date then ID:
```sql
COUNT(*) OVER (ORDER BY e.EnrollmentDate, e.Enrollment_ID) AS RunningTotal
```
```
Enrollment_ID | Student_ID | Course_ID | EnrollmentDate | RunningTotal
2             | 2          | 102       | 2021-08-01      | 1
4             | 4          | 104       | 2021-08-05      | 2
7             | 7          | 107       | 2021-08-15      | 3
...
13            | 3          | 104       | 2022-08-28      | 14
```

**Q16 — Senior/Junior classification** (4-year cutoff from the current date):
```sql
CASE WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
     THEN 'Senior' ELSE 'Junior' END AS StudentStatus
```
```
Student_ID | First_name | EnrollmentDate | StudentStatus
1          | Rahul      | 2022-07-01     | Senior
2          | Priya      | 2021-07-15     | Senior
...
```
> All 10 students are currently classified **Senior**, since every `EnrollmentDate` in the seed data is more than 4 years before the query's run date.

---

## 🛠️ Tech Stack

| Tool | Version | Purpose |
|------|---------|---------|
| 🐬 **MySQL** | 8.0+ | Relational database engine |
| 🗄️ **DDL** | Standard SQL | `CREATE DATABASE`, `CREATE TABLE`, constraints |
| ✏️ **DML** | Standard SQL | `INSERT`, `SELECT`, `UPDATE`, `DELETE` |
| 🔗 **Joins** | Standard SQL | `INNER JOIN`, `LEFT JOIN` across 3+ tables |
| 📊 **Aggregation** | Built-in | `GROUP BY`, `HAVING`, `COUNT`, `AVG`, `MAX` |
| 🪟 **Window Functions** | MySQL 8.0+ | `COUNT(*) OVER (ORDER BY ...)` |
| 🗓️ **Date Functions** | Built-in | `YEAR()`, `CURDATE()`, `DATE_SUB()` |
| 🔤 **String Functions** | Built-in | `CONCAT()` |
| 🏷️ **Conditional Logic** | Built-in | `CASE WHEN ... THEN ... ELSE ... END` |

---

## 📈 Results & Insights

- ✅ **5 Related Tables, 14 Active Enrollments** after one update and one delete
- 📚 **Average Course Load** — 3.5 credits per course across all 12 courses
- 💰 **Top Earner In Computer Engineering** — Emily Smith at ₹70,000.00
- 🎓 **Every Student Currently Reads As "Senior"** under the 4-year enrollment cutoff
- 🔎 **No Oversubscribed Courses (Yet)** — the busiest course has just 3 enrollments, so both the `HAVING > 5` and subquery `HAVING > 10` checks correctly return empty
- 🔗 **INNER vs. LEFT JOIN Produced Identical Results Here** — a direct illustration that the two only diverge when unmatched rows actually exist
- 🧮 **Running Total Confirms Chronological Enrollment Order** — 14 enrollments counted in date order via the window function

---

## 🏆 Advantages

| Advantage | Detail |
|-----------|--------|
| 🔗 **Realistic Multi-Table Design** | Two separate FK relationships into `Departments` mirror real institutional structure |
| 🔎 **`HAVING` vs. `WHERE` Clarity** | Query set makes the row-filter vs. group-filter distinction concrete |
| 🧩 **AND/OR Set Logic Side-by-Side** | Q5 and Q6 show how the same join answers two different questions depending on aggregation |
| 🪟 **Modern SQL Features** | Window function usage goes beyond basic CRUD into analytical SQL |
| 📚 **Progressive Difficulty** | Questions build from simple filters to joins, subqueries, and window functions |
| 🧪 **Extensible** | New tables (e.g. `Grades`, `Attendance`) would slot in using the same FK conventions |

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

> *"A university runs on relationships — between students and courses, departments and staff — and SQL is how you ask it questions."*

**🎓 Role:** Junior Python Developer | Programming Enthusiast \
**📍 Location:** India\
**🛠️ Skills:** SQL · MySQL · Joins & Subqueries · Window Functions · Relational Database Design

</div>

---

<div align="center">

---

*Made with ❤️ and ☕ — Last updated: 12 August, 2026*

</div>
