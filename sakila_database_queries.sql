-- ============================================================================
-- Sakila Sample Database: Exploratory SQL Queries
-- Tool: MySQL Workbench
-- Note: Query outputs are documented inline below each statement.
-- ============================================================================

-- Q1: Which actors have the first name "Scarlett"?
SELECT
    actor_id,
    first_name,
    last_name
FROM actor
WHERE first_name = 'SCARLETT';

-- Output:
-- actor_id | first_name | last_name
-- 81       | SCARLETT   | DAMON
-- 124      | SCARLETT   | BENING


-- Q2: Which actors have last names that contain the substring "son"?
SELECT
    actor_id,
    first_name,
    last_name
FROM actor
WHERE last_name LIKE '%son%'
ORDER BY first_name ASC;

-- Output:
-- actor_id | first_name | last_name
-- 146      | ALBERT     | JOHANSSON
-- 65       | ANGELA     | HUDSON
-- 6        | BETTE      | NICHOLSON
-- 61       | CHRISTIAN  | NEESON
-- 62       | JAYNE      | NEESON
-- 8        | MATTHEW    | JOHANSSON
-- 154      | MERYL      | GIBSON
-- 64       | RAY        | JOHANSSON
-- 168      | WILL       | WILSON


-- Q3: Return the first, last, and full names of actors with "son" in their
--     last name, sorted alphabetically by first name.
SELECT
    first_name,
    last_name,
    CONCAT(first_name, ' ', last_name) AS full_name
FROM actor
WHERE last_name LIKE '%son%'
ORDER BY first_name ASC;

-- Output:
-- first_name | last_name | full_name
-- ALBERT     | JOHANSSON | ALBERT JOHANSSON
-- ANGELA     | HUDSON    | ANGELA HUDSON
-- BETTE      | NICHOLSON | BETTE NICHOLSON
-- CHRISTIAN  | NEESON    | CHRISTIAN NEESON
-- JAYNE      | NEESON    | JAYNE NEESON
-- MATTHEW    | JOHANSSON | MATTHEW JOHANSSON
-- MERYL      | GIBSON    | MERYL GIBSON
-- RAY        | JOHANSSON | RAY JOHANSSON
-- WILL       | WILSON    | WILL WILSON


-- Q4: How many total last name entries occur in the "actor" table?
SELECT
    COUNT(last_name) AS total_last_names
FROM actor;

-- Output: 200


-- Q5: How many distinct last names occur in the "actor" table?
SELECT
    COUNT(DISTINCT last_name) AS distinct_last_names
FROM actor;

-- Output: 121


-- Q6: How many distinct countries are listed in the "country" table?
SELECT
    COUNT(DISTINCT country) AS distinct_countries
FROM country;

-- Output: 109


-- Q7: List all languages in the "language" table, sorted alphabetically.
SELECT
    language_id,
    name
FROM language
ORDER BY name ASC;

-- Output:
-- language_id | name
-- 1           | English
-- 5           | French
-- 6           | German
-- 2           | Italian
-- 3           | Japanese
-- 4           | Mandarin


-- Q8: What is the total payment amount and average payment per customer?
-- Step 1 (Schema check): Inspect payment and customer tables for a shared join key.
-- SELECT * FROM payment LIMIT 5;
-- SELECT * FROM customer LIMIT 5;

-- Step 2: Join payment and customer on customer_id, group by primary key to avoid
-- merging customers who share a name, and return the first 10 alphabetical records.
SELECT
    c.first_name,
    c.last_name,
    ROUND(SUM(p.amount), 2) AS total_spent,
    ROUND(AVG(p.amount), 2) AS avg_payment
FROM payment AS p
INNER JOIN customer AS c
    ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY c.first_name ASC, c.last_name ASC
LIMIT 10;

-- Output (First 10 Alphabetical Customers):
-- first_name | last_name | total_spent | avg_payment
-- AARON      | SELBY     | 110.76      | 4.62
-- ADAM       | GOOCH     | 101.78      | 4.63
-- ADRIAN     | CLARY     | 74.81       | 3.94
-- AGNES      | BISHOP    | 98.77       | 4.29
-- ALAN       | KAHN      | 124.74      | 4.80
-- ALBERT     | CROUSE    | 99.77       | 4.34
-- ALBERTO    | HENNING   | 66.79       | 3.18
-- ALEX       | GRESHAM   | 151.67      | 4.60
-- ALEXANDER  | FENNELL   | 151.64      | 4.21
-- ALFRED     | CASILLAS  | 120.74      | 4.64


-- Q9: List the top 5 customers by total payment amount.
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

-- Output:
-- first_name | last_name | total_spent
-- KARL       | SEAL      | 221.55
-- ELEANOR    | HUNT      | 216.54
-- CLARA      | SHAW      | 195.58
-- MARION     | SNYDER    | 194.61
-- RHONDA     | KENNEDY   | 194.61
