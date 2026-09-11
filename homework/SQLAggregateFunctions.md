# SQL Aggregate Functions, GROUP BY, HAVING, and DISTINCT

## Table Creation

```sql
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    emp_salary DECIMAL(10, 2) NOT NULL,
    emp_city VARCHAR(100) NOT NULL
);
```

## Insert Sample Data

```sql
INSERT INTO employees (emp_id, emp_name, emp_salary, emp_city) VALUES
(101, 'Amit Sharma', 85000.00, 'Mumbai'),
(102, 'Priya Patel', 95000.00, 'Mumbai'),
(103, 'Rahul Verma', 60000.00, 'Delhi'),
(104, 'Ananya Iyer', 110000.00, 'Bangalore'),
(105, 'Vikram Singh', 55000.00, 'Delhi'),
(106, 'Sneha Reddy', 105000.00, 'Bangalore'),
(107, 'Rohan Das', 72000.00, 'Kolkata');
```

---

# Concepts Covered

- Aggregate Functions
  - `COUNT()`
  - `SUM()`
  - `MIN()`
  - `MAX()`
  - `AVG()`
- `GROUP BY`
- `ORDER BY`
- `HAVING`
- `DISTINCT`
- Conditional Aggregation using `CASE`

---

# Queries

## 1. Find the Total Number of Employees in Each City

```sql
SELECT emp_city, COUNT(*) AS cnt
FROM employees
GROUP BY emp_city;
```

### Output

| City | Count |
|------|--------|
| Mumbai | 2 |
| Delhi | 2 |
| Bangalore | 2 |
| Kolkata | 1 |

---

## 2. Find the Total Number of Employees in Each City and Sort by Count (Ascending)

### Method 1

```sql
SELECT emp_city, COUNT(*) AS cnt
FROM employees
GROUP BY emp_city
ORDER BY cnt ASC;
```

### Method 2

```sql
SELECT emp_city, COUNT(emp_id) AS cnt
FROM employees
GROUP BY emp_city
ORDER BY cnt;
```

---

## 3. Find the Number of Employees in Each City Whose Salary is Greater Than or Equal to 90,000

### Method 1: Using SUM with CASE

```sql
SELECT emp_city,
       SUM(CASE WHEN emp_salary >= 90000 THEN 1 ELSE 0 END) AS cnt
FROM employees
GROUP BY emp_city
ORDER BY cnt DESC, emp_city DESC;
```

### Method 2: Using COUNT with CASE

```sql
SELECT emp_city,
       COUNT(CASE WHEN emp_salary >= 90000 THEN 1 END) AS cnt
FROM employees
GROUP BY emp_city;
```

---

## 4. Find the Maximum Employee Salary in Each City

```sql
SELECT emp_city,
       MAX(emp_salary) AS max_salary
FROM employees
GROUP BY emp_city;
```

---

## 5. Find the Minimum Employee Salary in Each City

```sql
SELECT emp_city,
       MIN(emp_salary) AS min_salary
FROM employees
GROUP BY emp_city;
```

---

## 6. Find Cities Where the Minimum Salary is Greater Than or Equal to 85,000

```sql
SELECT emp_city,
       MIN(emp_salary) AS min_salary
FROM employees
GROUP BY emp_city
HAVING MIN(emp_salary) >= 85000;
```

### Output

| City | Minimum Salary |
|------|---------------|
| Mumbai | 85000 |
| Bangalore | 105000 |

---

## 7. Find Distinct Cities

```sql
SELECT DISTINCT emp_city
FROM employees;
```

### Output

- Mumbai
- Delhi
- Bangalore
- Kolkata

---

# Key Learnings

- `GROUP BY` is used to group records based on a column.
- Aggregate functions perform calculations on grouped data.
- `HAVING` filters groups after aggregation.
- `DISTINCT` removes duplicate values.
- Conditional aggregation can be performed using `CASE` statements with `SUM()` or `COUNT()`.

---

## Author

**Ishaan Sharma**  
B.Tech CSE, Chandigarh University