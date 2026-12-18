# Data Transformer

## 📌 Project Overview
**Data Transformer** is a MySQL database project designed to manage customer information and their orders. It demonstrates database creation, table relationships, foreign keys, and SQL queries using subqueries.

## 🛠️ Technologies Used
- MySQL
- SQL

## 📂 Database Structure

### 1. Customers Table
Stores customer information.

| Column | Description |
|---|---|
| CustomerID | Primary Key |
| FirstName | Customer first name |
| LastName | Customer last name |
| Email | Customer email |
| RegistrationDate | Registration date |

### 2. Orders Table
Stores customer order details.

| Column | Description |
|---|---|
| OrderID | Primary Key |
| CustomerID | Foreign Key |
| OrderDate | Order date |
| Amount | Order amount |

### 3. Employees Table
Stores employee information.

## 🔑 SQL Concepts Practiced
- CREATE DATABASE
- CREATE TABLE
- INSERT INTO
- PRIMARY KEY
- FOREIGN KEY
- AUTO_INCREMENT
- SELECT
- UPDATE
- JOIN
- SUBQUERIES
- AVG() Function

## 📊 Subquery Practice

**Problem:** Find customers who have placed orders worth more than the average order amount.

```sql
SELECT *
FROM Orders
WHERE Amount > (
    SELECT AVG(Amount)
    FROM Orders
);
```

## 🎯 Project Objectives
- Understand relational database management.
- Practice primary and foreign key relationships.
- Manage customer and order records.
- Learn SQL subqueries.
- Improve MySQL query-writing skills.

## 👨‍💻 Author
**Harshit Bhanushali**

GitHub: [banushaliharshit26-a11y](https://github.com/banushaliharshit26-a11y)

---

⭐ If you find this project useful, feel free to explore it and learn from it.
