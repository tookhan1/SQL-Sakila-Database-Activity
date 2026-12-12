# Sakila DVD Rental Database: Exploratory SQL Analysis

An exploratory SQL project querying the **MySQL Sakila sample database** in MySQL Workbench to analyze actor records, catalog reference tables, and customer payment behavior across relational tables.

---

## Project Scope & SQL Techniques Used
* **Filtering & Pattern Matching:** `WHERE`, `LIKE '%son%'`, `ORDER BY`
* **String Manipulation & Aliases:** `CONCAT()`, `AS` column and table aliases
* **Aggregations & Cardinality Checks:** `COUNT()`, `COUNT(DISTINCT)`, `SUM()`, `AVG()`, `ROUND()`
* **Relational Joins & Grouping:** `INNER JOIN` on primary/foreign keys (`customer_id`), multi-column `GROUP BY`, and `LIMIT` ranking

---

## Summary of Key Findings

| Metric / Question | Result |
| :--- | :--- |
| **Actors Named "Scarlett"** | **2** (`Scarlett Damon`, `Scarlett Bening`) |
| **Actors with "son" in Last Name** | **9** (led alphabetically by `Albert Johansson`) |
| **Total vs. Distinct Actor Last Names** | **200** total rows across **121** unique last names (`79` shared surnames) |
| **Distinct Countries in Reference Table** | **109** countries |
| **Supported Film Languages** | **6** (`English`, `French`, `German`, `Italian`, `Japanese`, `Mandarin`) |
| **Top-Spending Customer** | **Karl Seal** (`$221.55` total spend), followed by **Eleanor Hunt** (`$216.54`) |

---

## Selected Queries & Results

### 1. Actor Name Filtering & String Concatenation (Q1–Q3)
```sql
SELECT
    first_name,
    last_name,
    CONCAT(first_name, ' ', last_name) AS full_name
FROM actor
WHERE last_name LIKE '%son%'
ORDER BY first_name ASC;
