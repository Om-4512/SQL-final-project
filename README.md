# 🎓 University Database Management System (`universitydb`)

![SQL](https://img.shields.io/badge/Language-SQL-blue?style=for-the-badge&logo=mysql)
![Database](https://img.shields.io/badge/Database-MySQL-orange?style=for-the-badge&logo=mysql)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen?style=for-the-badge)

## 📌 Project Overview
The **University Database Management System (`universitydb`)** is a relational database project designed to manage and organize university data efficiently. It handles information regarding academic departments, students, courses, instructors, and course enrollments, demonstrating core to advanced SQL concepts including DDL, DML, Joins, Aggregations, Subqueries, Window Functions, and Conditional Logic.

---

## 🗄️ Database Schema & Design

The database consists of **5 interconnected tables** normalized to ensure data integrity and eliminate redundancy:

### 1. Entity-Relationship (ER) Overview
```text
+---------------+       +---------------+       +---------------+
|  departments  |1     *|    courses    |*     1|  enrollments  |
+---------------+-------+---------------+-------+---------------+
| departmentid  |       | courseid      |       | enrollmentid  |
| departmentname|       | coursename    |       | studentid (FK)|
+---------------+       | departmentid  |       | courseid (FK) |
        |1              | credits       |       | enrollmentdate|
        |               +---------------+       +---------------+
        |                                               |*
        |*                                              |
+---------------+                               +---------------+
|  instructors  |                               |   students    |
+---------------+                               +---------------+
| instructorid  |                               | studentid     |
| firstname     |                               | firstname     |
| lastname      |                               | lastname      |
| email         |                               | email         |
| departmentid  |                               | birthdate     |
| salary        |                               | enrollmentdate|
+---------------+                               +---------------+
```

### 2. Table Structures

| Table Name | Primary Key | Foreign Keys | Description |
| :--- | :--- | :--- | :--- |
| **`departments`** | `departmentid` | — | Stores university academic departments (CS, Mathematics, Physics). |
| **`students`** | `studentid` | — | Stores personal details, unique emails, and enrollment dates of students. |
| **`courses`** | `courseid` | `departmentid` | Contains course names, credit hours, and linked department IDs. |
| **`instructors`** | `instructorid` | `departmentid` | Holds faculty details, contact emails, department links, and salaries. |
| **`enrollments`** | `enrollmentid` | `studentid`, `courseid` | Junction table tracking which student enrolled in which course and when. |

---

## 🚀 Key SQL Features & Query Outputs

Below are the key queries executed in `Final Project SQL.sql` along with their corresponding output snapshots:

### 1. Retrieve All Students
Fetches the complete records of all registered students in the database.
```sql
SELECT * FROM students;
```
**Output:**
![All Students Output](1.png)

---

### 2. Update & Filter Recent Enrollments
Updates student email (`studentid = 3`) and filters students enrolled after `2022-12-31`.
```sql
UPDATE students SET email = 'om.j@email.com' WHERE studentid = 3;

SELECT * FROM students 
WHERE enrollmentdate > '2022-12-31';
```
**Output:**
![Recent Enrollments Output](2.png)

---

### 3. Department-Specific Courses (`JOIN` & `LIMIT`)
Retrieves courses and credits offered by the **Mathematics** department.
```sql
SELECT c.coursename, c.credits 
FROM courses c JOIN departments d 
ON c.departmentid = d.departmentid
WHERE d.departmentname = 'mathematics' LIMIT 5;
```
**Output:**
![Mathematics Courses Output](3.png)

---

### 4. Course Enrollment Count (`GROUP BY` & `HAVING`)
Identifies courses with more than 1 enrolled student.
```sql
SELECT courseid, COUNT(studentid) AS total_students
FROM enrollments GROUP BY courseid
HAVING COUNT(studentid) > 1;
```
**Output:**
![Course Enrollment Count Output](4.png)

---

### 5. Students Enrolled in Both SQL & Data Structures (Self-Join)
Finds students who have taken both `'introduction to sql'` and `'data structures'`.
```sql
SELECT s.firstname, s.lastname
FROM students s
JOIN enrollments e1 ON s.studentid = e1.studentid
JOIN courses c1 ON e1.courseid = c1.courseid
JOIN enrollments e2 ON s.studentid = e2.studentid
JOIN courses c2 ON e2.courseid = c2.courseid
WHERE c1.coursename = 'introduction to sql' AND c2.coursename = 'data structures';
```
**Output:**
![Students in Both Courses Output](5.png)

---

### 6. Students Enrolled in Either SQL or Data Structures (`IN` & `DISTINCT`)
Lists unique students enrolled in at least one of the two courses.
```sql
SELECT DISTINCT s.firstname, s.lastname
FROM students s
JOIN enrollments e ON s.studentid = e.studentid
JOIN courses c ON e.courseid = c.courseid
WHERE c.coursename IN ('introduction to sql', 'data structures');
```
**Output:**
![Students in Either Course Output](6.png)

---

### 7. Average Course Credits (`AVG`)
Calculates the mean credit value across all available courses.
```sql
SELECT AVG(credits) AS average_credits FROM courses;
```
**Output:**
![Average Credits Output](7.png)

---

### 8. Highest Salary in Computer Science (`MAX` & `JOIN`)
Finds the maximum instructor salary within the Computer Science department.
```sql
SELECT MAX(i.salary) AS max_cs_salary
FROM instructors i
JOIN departments d ON i.departmentid = d.departmentid
WHERE d.departmentname = 'computer science';
```
**Output:**
![Max CS Salary Output](8.png)

---

### 9. Department-Wise Student Enrollment (`COUNT DISTINCT` & `GROUP BY`)
Counts total unique students enrolled across each academic department.
```sql
SELECT d.departmentname, COUNT(DISTINCT e.studentid) AS students_enrolled
FROM departments d
JOIN courses c ON d.departmentid = c.departmentid
JOIN enrollments e ON c.courseid = e.courseid
GROUP BY d.departmentname;
```
**Output:**
![Department Wise Enrollment Output](9.png)

---

### 10. Advanced SQL Operations Included in Script
* **Inner & Left Joins:** Mapping all students with their enrolled courses (including unassigned records).
* **Nested Subqueries:** Filtering students enrolled in high-demand courses (`COUNT > 10`).
* **Date & String Functions:** Extracting enrollment years via `YEAR()` and formatting full names using `CONCAT()`.
* **Window Functions:** Calculating cumulative enrollments over time using `SUM(1) OVER (ORDER BY enrollmentdate, enrollmentid)`.
* **Conditional Categorization:** Classifying students as `'senior'` or `'junior'` based on enrollment duration using `CASE WHEN`.

---

## 🛠️ How to Run This Project
1. Open **MySQL Workbench** or any SQL client/terminal.
2. Clone or download this repository and ensure all output screenshots (`1.png` to `9.png`) are in the root folder alongside `README.md`.
3. Open and execute `Final  Project  SQL.sql` to create the `universitydb` database, populate tables, and run all analytical queries.

---

<div align="center">
  <h3>✨ Authored by Om Jani ✨</h3>
</div>
