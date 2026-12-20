USE personal_expenses_db;

-- =========================================
-- 1. RETRIEVING RECORDS
-- =========================================

-- Display all expenses
SELECT * FROM expenses;

-- Retrieve expenses by category
SELECT *
FROM expenses
WHERE category = 'Food';

-- Retrieve expenses above or equal to 700
SELECT *
FROM expenses
WHERE amount >= 700;


-- =========================================
-- 2. AGGREGATE FUNCTIONS
-- =========================================

-- Count expenses in each category
SELECT category, COUNT(*) AS total_count
FROM expenses
GROUP BY category;

-- Calculate total expenditure
SELECT SUM(amount) AS total_expenditure
FROM expenses;

-- Calculate expenditure for each category
SELECT category, SUM(amount) AS category_expenditure
FROM expenses
GROUP BY category;

-- Find categories with expenditure above 500
SELECT category, SUM(amount) AS total_exp
FROM expenses
GROUP BY category
HAVING total_exp > 500;

-- Find the category with the highest expenditure
SELECT category, SUM(amount) AS total_expenditure
FROM expenses
GROUP BY category
ORDER BY total_expenditure DESC
LIMIT 1;


-- =========================================
-- 3. DATE FILTERING
-- =========================================

-- Retrieve expenses from December 2026
SELECT *
FROM expenses
WHERE exp_date >= '2026-12-01'
  AND exp_date < '2027-01-01';


-- =========================================
-- 4. SORTING RECORDS
-- =========================================

-- Sort by date: oldest first
SELECT *
FROM expenses
ORDER BY exp_date ASC;

-- Sort by date: newest first
SELECT *
FROM expenses
ORDER BY exp_date DESC;

-- Sort by amount: lowest first
SELECT *
FROM expenses
ORDER BY amount ASC;

-- Sort by amount: highest first
SELECT *
FROM expenses
ORDER BY amount DESC;

-- =========================================
-- 5. UPDATING RECORDS
-- =========================================

-- Update the expense amount for expense ID 103
UPDATE expenses
SET amount = 70
WHERE exp_id = 103;

-- =========================================
-- 6. DELETING RECORDS
-- =========================================

-- Delete expense ID 104
DELETE FROM expenses
WHERE exp_id = 104;

-- =========================================
-- 7. VERIFY FINAL RECORDS
-- =========================================

SELECT * FROM expenses;
