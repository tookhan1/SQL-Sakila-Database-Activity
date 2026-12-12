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
```
* Returns **9 actors** whose last name contains `"son"` (`Albert Johansson`, `Angela Hudson`, `Bette Nicholson`, `Christian Neeson`, `Jayne Neeson`, `Matthew Johansson`, `Meryl Gibson`, `Ray Johansson`, and `Will Wilson`).

---

### 2. Catalog & Reference Table Cardinality (Q4–Q7)
```sql
SELECT
    COUNT(last_name) AS total_last_names,
    COUNT(DISTINCT last_name) AS distinct_last_names
FROM actor;
```
* **Actor Surnames:** Out of **200** actor records, there are **121** distinct last names, showing significant surname overlap across the cast table.
* **Geography & Languages:** The `country` table spans **109** distinct countries, and the `language` table contains **6** languages (`English`, `French`, `German`, `Italian`, `Japanese`, `Mandarin`).

---

### 3. Customer Revenue & Average Transaction Size (Q8–Q9)
Joining `payment` (`p`) to `customer` (`c`) on `customer_id` connects individual rental transactions to customer profiles. Grouping by `c.customer_id` alongside first and last name ensures customers who share a name are never merged together.

```sql
SELECT
    c.first_name,
    c.last_name,
    ROUND(SUM(p.amount), 2) AS total_spent
FROM payment AS p
INNER JOIN customer AS c
    ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 5;
```

| Rank | First Name | Last Name | Total Spent |
| :--- | :--- | :--- | :--- |
| **1** | KARL | SEAL | **$221.55** |
| **2** | ELEANOR | HUNT | **$216.54** |
| **3** | CLARA | SHAW | **$195.58** |
| **4 (tie)** | MARION | SNYDER | **$194.61** |
| **4 (tie)** | RHONDA | KENNEDY | **$194.61** |

---

## Repository Files
* `sakila_database_queries.sql` — Full MySQL script containing all 9 questions, step-by-step analytical notes, and inline query outputs.
