# Task 5 — SQL Joins (Inner, Left, Right, Full)

## 📖 Overview

This task explores how to combine data from multiple tables using different types of **SQL Joins**.  
The goal is to understand how `INNER`, `LEFT`, `RIGHT`, and `FULL OUTER JOIN` work, along with practical examples of multi-table joins, cross joins, and self joins.

---

## 📂 Files

- **task5.sql** → Contains SQL queries for INNER, LEFT, RIGHT, FULL joins, and advanced join examples.
- **screenshots/** → Folder with proof of execution for each join query.
- **README.md** → Documentation of the task and interview questions.

---

## 🔍 Queries Implemented

1. INNER JOIN: Users with their orders.
2. LEFT JOIN: All users, with or without orders.
3. RIGHT JOIN: All orders, even without matching users.
4. FULL OUTER JOIN (simulated with UNION in MySQL).
5. Multi-table JOIN: Orders with user names and product details.
6. CROSS JOIN: Cartesian product of users and products.
7. SELF JOIN: Compare users with same phone number.

---

## 📸 Screenshots

- `inner_join.png`
- `left_join.png`
- `right_join.png`
- `full_join.png`
- `three_table_join.png`
- `cross_join.png`
- `self_join.png`

---

## ✅ Learning Outcomes

- Understood the difference between INNER, LEFT, RIGHT, and FULL JOIN.
- Learned how to join multiple tables in one query.
- Practiced CROSS JOIN and SELF JOIN.
- Learned how to simulate FULL OUTER JOIN in MySQL.
- Gained insight into Cartesian products and their risks.

---

## 💡 Interview Questions

1. **Difference between INNER and LEFT JOIN?**  
   INNER JOIN → returns only matching rows.  
   LEFT JOIN → returns all rows from left table + matching rows from right.

2. **What is a FULL OUTER JOIN?**  
   Combines LEFT + RIGHT, returns all rows from both tables (with NULLs where no match).

3. **Can joins be nested?**  
   Yes, you can join multiple tables sequentially.

4. **How to join more than 2 tables?**  
   Use multiple JOIN statements in one query.

5. **What is a cross join?**  
   Produces Cartesian product of both tables (all combinations).

6. **What is a natural join?**  
   A join that automatically matches columns with the same name (not recommended usually).

7. **Can you join tables without foreign key?**  
   Yes, joins only need related columns, not declared FKs.

8. **What is a self-join?**  
   Joining a table with itself (useful for hierarchical/duplicate checks).

9. **What causes Cartesian product?**  
   Missing join condition or using CROSS JOIN without WHERE.

10. **How to optimize joins?**
    - Use proper indexes on join keys.
    - Select only needed columns.
    - Avoid unnecessary nested queries.
