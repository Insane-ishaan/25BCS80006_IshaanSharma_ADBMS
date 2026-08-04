# Experiment 4 — SQL JOIN Operations

**Course:** Advanced Database Management Systems (ADBMS)
**Student:** Ishaan Sharma
**UID:** 25BCS80006

---

# Experiment 4.1 — INNER JOIN and LEFT JOIN

## Objective

To understand the working of SQL JOIN operations by combining data from multiple related tables. This experiment demonstrates the use of **INNER JOIN** and **LEFT JOIN** to retrieve meaningful information from the `Customers`, `Orders`, and `Products` tables.

---

## Problem Statements

### Query 1

Display the **customer name** along with the **order date** for every customer who has placed an order.

### Query 2

Display the **customer name** and the **product name** for all customers. Customers who have not placed any orders should also be included in the result.

### Query 3

Display the **product name** and the corresponding **order date** for every product that has been ordered.

---

## Solution

### Query 1 — Customers Who Placed Orders (INNER JOIN)

```sql
SELECT cust.customer_name,
       od.order_date
FROM customers AS cust
INNER JOIN orders AS od
ON cust.customer_id = od.customer_id;
```

### Explanation

* `INNER JOIN` returns only those rows where matching `customer_id` values exist in both the **Customers** and **Orders** tables.
* Customers without any orders are excluded from the result.

---

### Query 2 — All Customers and Their Ordered Products (LEFT JOIN)

```sql
SELECT cust.customer_name,
       p.product_name
FROM customers AS cust
LEFT JOIN orders AS od
ON cust.customer_id = od.customer_id
LEFT JOIN products AS p
ON od.product_name = p.product_name;
```

### Explanation

* `LEFT JOIN` returns all customers from the **Customers** table.
* If a customer has placed an order, the corresponding product name is displayed.
* Customers with no orders are still included, with `NULL` shown for the product name.

---

### Query 3 — Products That Have Been Ordered (INNER JOIN)

```sql
SELECT p.product_name,
       od.order_date
FROM products AS p
INNER JOIN orders AS od
ON p.product_name = od.product_name;
```

### Explanation

* This query joins the **Products** and **Orders** tables using `product_name`.
* Only products that appear in both tables are displayed.
* Products that have never been ordered are excluded.

---

# Experiment 4.2 — FULL OUTER JOIN

## Objective

To understand the use of the **FULL OUTER JOIN** operation for combining records from two tables while preserving all rows from both tables.

---

## Problem Statement

Perform a **FULL OUTER JOIN** between the `student` and `course` tables using `Course_id` as the common attribute and display the resulting joined table.

---

## Solution

```sql
SELECT *
FROM student
FULL OUTER JOIN course
ON student.Course_id = course.Course_id;
```

---

## Explanation

* `FULL OUTER JOIN` returns every row from both the **Student** and **Course** tables.
* If a matching `Course_id` exists in both tables, the records are combined.
* If no matching record exists in either table, the missing values are represented as `NULL`.
* This join is useful when all records from both tables must be included regardless of whether a match exists.

---

# Key Concepts Covered

| Concept             | Description                                                                  |
| ------------------- | ---------------------------------------------------------------------------- |
| **INNER JOIN**      | Returns only matching rows from both tables.                                 |
| **LEFT JOIN**       | Returns all rows from the left table and matching rows from the right table. |
| **FULL OUTER JOIN** | Returns all rows from both tables, filling unmatched columns with `NULL`.    |
| **ON Clause**       | Specifies the condition used to match rows between tables.                   |
| **NULL Values**     | Represent missing or unmatched data in outer joins.                          |

---

# Summary

This experiment demonstrates different SQL JOIN operations used to combine related data from multiple tables.

* **INNER JOIN** retrieves only matching records.
* **LEFT JOIN** preserves all records from the left table while retrieving matching data from the right table.
* **FULL OUTER JOIN** preserves every record from both tables, making it useful for identifying unmatched data.

Understanding these JOIN operations is essential for querying relational databases efficiently and combining information spread across multiple tables.

---