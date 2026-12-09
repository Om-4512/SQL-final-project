<div align="center">

# 🎓 University Database Management System (`universitydb`)

**A Comprehensive Relational Database & Analytical SQL Portfolio Project**

![MySQL](https://img.shields.io/badge/Database-MySQL-00758F?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-F29111?style=for-the-badge&logo=sqlite&logoColor=white)
![Status](https://img.shields.io/badge/Status-Completed-2EA44F?style=for-the-badge)

*Modeling academic departments, student enrollments, course catalogs, and faculty analytics using normalized relational architecture and advanced DQL.*

</div>

---

## 📋 Table of Contents

- [Database Schema & Architecture](#-database-schema--architecture)
- [Setup & Installation](#-setup--installation)
- [SQL Queries & Execution Screenshots](#-sql-queries--execution-screenshots)
  - [1. Basic Retrieval & Data Updates](#1-basic-retrieval--data-updates)
  - [2. Filtering & Table Joins](#2-filtering--table-joins)
  - [3. Aggregations & Grouping](#3-aggregations--grouping)
  - [4. Set Logic & Multi-Condition Joins](#4-set-logic--multi-condition-joins)
  - [5. Scalar & Department Analytics](#5-scalar--department-analytics)
  - [6. Advanced Joins & Subqueries](#6-advanced-joins--subqueries)
  - [7. Date, String, Window & Conditional Functions](#7-date-string-window--conditional-functions)
- [Key SQL Concepts Demonstrated](#-key-sql-concepts-demonstrated)

---

## 🗄️ Database Schema & Architecture

The `universitydb` database is built on **5 normalized relational tables** enforced by primary keys, foreign keys, `AUTO_INCREMENT`, and `UNIQUE` constraints:

1. **`departments`**: Stores academic department records (`departmentid`, `departmentname`).
2. **`students`**: Stores student profiles and enrollment dates (`studentid`, `firstname`, `lastname`, `email`, `birthdate`, `enrollmentdate`).
3. **`courses`**: Stores course catalog offerings linked to departments (`courseid`, `coursename`, `departmentid`, `credits`).
4. **`instructors`**: Stores faculty members and compensation details linked to departments (`instructorid`, `firstname`, `lastname`, `email`, `departmentid`, `salary`).
5. **`enrollments`**: Resolves the many-to-many relationship between students and courses (`enrollmentid`, `studentid`, `courseid`, `enrollmentdate`).

---

## 🚀 Setup & Installation

1. Install **MySQL Server** and **MySQL Workbench** (or any compatible SQL client).
2. Download `Final Project SQL.sql` along with the execution screenshots (`1.png` through `16.png`) into the same directory.
3. Open and execute `Final Project SQL.sql` in MySQL Workbench to initialize the `universitydb` schema, insert sample records, and run the analytical queries.

---

## 📊 SQL Queries & Execution Screenshots

### 1. Basic Retrieval & Data Updates

#### Query 1: Retrieve all student records
```sql
SELECT * FROM students;
```
**Execution Output:**
![Query 1 Output](1.png)

---

#### Query 2: Update a student's email and filter enrollments after 2022
```sql
UPDATE students SET email = 'om.j@email.com' WHERE studentid = 3;

SELECT * FROM students 
WHERE enrollmentdate > '2022-12-31';
```
**Execution Output:**
![Query 2 Output](2.png)

---

### 2. Filtering & Table Joins

#### Query 3: Retrieve courses offered by the Mathematics department
```sql
SELECT c.coursename, c.credits 
FROM courses c 
JOIN departments d ON c.departmentid = d.departmentid
WHERE d.departmentname = 'mathematics' 
LIMIT 5;
```
**Execution Output:**
![Query 3 Output](3.png)

---

### 3. Aggregations & Grouping

#### Query 4: Identify courses with more than 1 enrolled student
```sql
SELECT courseid, COUNT(studentid) AS total_students
FROM enrollments 
GROUP BY courseid
HAVING COUNT(studentid) > 1;
```
**Execution Output:**
![Query 4 Output](4.png)

---

### 4. Set Logic & Multi-Condition Joins

#### Query 5: Students enrolled in BOTH 'Introduction to SQL' AND 'Data Structures'
```sql
SELECT s.firstname, s.lastname
FROM students s
JOIN enrollments e1 ON s.studentid = e1.studentid
JOIN courses c1 ON e1.courseid = c1.courseid
JOIN enrollments e2 ON s.studentid = e2.studentid
JOIN courses c2 ON e2.courseid = c2.courseid
WHERE c1.coursename = 'introduction to sql' 
  AND c2.coursename = 'data structures';
```
**Execution Output:**
![Query 5 Output](5.png)

---

#### Query 6: Students enrolled in EITHER 'Introduction to SQL' OR 'Data Structures'
```sql
SELECT DISTINCT s.firstname, s.lastname
FROM students s
JOIN enrollments e ON s.studentid = e.studentid
JOIN courses c ON e.courseid = c.courseid
WHERE c.coursename IN ('introduction to sql', 'data structures');
```
**Execution Output:**
![Query 6 Output](6.png)

---

### 5. Scalar & Department Analytics

#### Query 7: Calculate the average credit value across all courses
```sql
SELECT AVG(credits) AS average_credits FROM courses;
```
**Execution Output:**
![Query 7 Output](7.png)

---

#### Query 8: Find the highest instructor salary in Computer Science
```sql
SELECT MAX(i.salary) AS max_cs_salary
FROM instructors i
JOIN departments d ON i.departmentid = d.departmentid
WHERE d.departmentname = 'computer science';
```
**Execution Output:**
![Query 8 Output](8.png)

---

#### Query 9: Count distinct enrolled students per academic department
```sql
SELECT d.departmentname, COUNT(DISTINCT e.studentid) AS students_enrolled
FROM departments d
JOIN courses c ON d.departmentid = c.departmentid
JOIN enrollments e ON c.courseid = e.courseid
GROUP BY d.departmentname;
```
**Execution Output:**
![Query 9 Output](9.png)

---

### 6. Advanced Joins & Subqueries

#### Query 10: Inner Join — Students with active course enrollments
```sql
SELECT s.firstname, s.lastname, c.coursename
FROM students s
INNER JOIN enrollments e ON s.studentid = e.studentid
INNER JOIN courses c ON e.courseid = c.courseid;
```
**Execution Output:**
![Query 10 Output](10.png)

---

#### Query 11: Left Join — All students and their enrolled courses
```sql
SELECT s.firstname, s.lastname, c.coursename
FROM students s
LEFT JOIN enrollments e ON s.studentid = e.studentid
LEFT JOIN courses c ON e.courseid = c.courseid;
```
**Execution Output:**
![Query 11 Output](11.png)

---

#### Query 12: Nested Subquery — Students in courses with > 10 enrollments
```sql
SELECT firstname, lastname 
FROM students 
WHERE studentid IN (
    SELECT studentid 
    FROM enrollments 
    WHERE courseid IN (
        SELECT courseid 
        FROM enrollments 
        GROUP BY courseid 
        HAVING COUNT(studentid) > 10
    )
);
```
**Execution Output:**
*(Returns an empty result set since the highest course enrollment in the dataset is 5 students).*
![Query 12 Output](12.png)

---

### 7. Date, String, Window & Conditional Functions

#### Query 13: Date Extraction — Extract student enrollment year
```sql
SELECT studentid, firstname, enrollmentdate, YEAR(enrollmentdate) AS enrollment_year
FROM students;
```
**Execution Output:**
![Query 13 Output](13.png)

---

#### Query 14: String Manipulation — Concatenate instructor first and last names
```sql
SELECT CONCAT(firstname, ' ', lastname) AS instructor_full_name
FROM instructors;
```
**Execution Output:**
![Query 14 Output](14.png)

---

#### Query 15: Window Function — Cumulative running total of enrollments over time
```sql
SELECT enrollmentid, enrollmentdate, studentid,
       SUM(1) OVER (ORDER BY enrollmentdate, enrollmentid) AS running_total_enrollments
FROM enrollments;
```
**Execution Output:**
![Query 15 Output](15.png)

---

#### Query 16: Conditional Logic (`CASE`) — Classify students as Senior or Junior
```sql
SELECT studentid, firstname, lastname, enrollmentdate,
CASE 
    WHEN enrollmentdate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'senior'
    ELSE 'junior'
END AS student_label
FROM students;
```
**Execution Output:**
![Query 16 Output](16.png)

---

## 🛠️ Key SQL Concepts Demonstrated

- **Relational Schema Design:** Primary & Foreign Keys, `AUTO_INCREMENT`, `UNIQUE`, and `NOT NULL` constraints.
- **Joins & Set Matching:** `INNER JOIN`, `LEFT JOIN`, and self-joins for `AND`/`OR` enrollment filtering.
- **Aggregations:** `COUNT()`, `DISTINCT`, `AVG()`, `MAX()`, `GROUP BY`, and `HAVING`.
- **Advanced Querying:** Multi-level nested subqueries, window functions (`SUM() OVER()`), date arithmetic (`YEAR()`, `DATE_SUB()`, `CURDATE()`), string formatting (`CONCAT()`), and conditional `CASE` statements.

---

<div align="center">

### Created by **Om Jani**

*University Database Management System (`universitydb`) • MySQL Portfolio Project*

</div>
