# LeetCode 595 - Big Countries

## 📌 Problem Description
A country is considered **big** if it meets at least one of the following conditions:
* It has an area of at least three million square kilometers (i.e., `3,000,000 km²`).
* It has a population of at least twenty-five million (i.e., `25,000,000`).

Write an SQL query to report the name, population, and area of the big countries.
## 💡 SQL Solutions

### Approach 1: Using `OR` (Standard Solution)
This approach uses a single `WHERE` clause combined with an `OR` operator. It is simple and straightforward.

```sql
SELECT name, population, area 
FROM World 
WHERE population >= 25000000 
   OR area >= 3000000;
```

### Approach 2: Using `UNION` (Optimized Solution)
Using `UNION` splits the queries into two independent searches and merges the unique results.

```sql
SELECT name, population, area
FROM World
WHERE population >= 25000000

UNION

SELECT name, population, area
FROM World
WHERE area >= 3000000;
```

## ⚡ Performance Analysis: `UNION` vs. `OR`

While both approaches return the correct output, **Approach 2 (`UNION`) is generally faster and more scalable** than Approach 1 (`OR`) on production-level datasets. Here is why:

### 1. Index Utilization
* **The Problem with `OR`**: When using `OR`, the database engine often struggles to utilize indexes efficiently on both columns simultaneously. If it cannot decide which index to use, it abandons them and defaults to a slow **Full Table Scan**, reading every single row in the database.
* **The Advantage of `UNION`**: By splitting the conditions, the database engine treats them as two completely separate queries. It can perform an **Index Scan** or **Index Seek** on the `population` column index for the first query, and another index scan on the `area` column index for the second query. 

### 2. Execution Plan Optimization
* `UNION` allows the query optimizer to choose the absolute best execution path for each specific condition. 
* Once both fast index-based searches are complete, the database merges the results and automatically filters out any duplicates (acting like a hash join or merge duplicate elimination).

### 3. Summary
* **Use `OR`** for small tables or rapid prototyping where readability is the only priority.
* **Use `UNION`** for large production databases where `population` and `area` are indexed columns to ensure predictable, fast query response times.
