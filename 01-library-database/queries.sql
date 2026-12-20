USE library_db;

-- 1. Display all books
SELECT *
FROM books;

-- 2. Search for a book using its ID
SELECT *
FROM books
WHERE book_id = 3;

-- 3. Find books within a price range
SELECT *
FROM books
WHERE price BETWEEN 500 AND 700;

-- 4. Sort books by price (ascending)
SELECT *
FROM books
ORDER BY price ASC;

-- 5. Sort books by price (descending)
SELECT *
FROM books
ORDER BY price DESC;

-- 6. Find the cheapest book
SELECT *
FROM books
ORDER BY price ASC
LIMIT 1;

-- 7. Find the three most expensive books
SELECT *
FROM books
ORDER BY price DESC
LIMIT 3;

-- 8. Update the price of a selected book
UPDATE books
SET price = 720
WHERE book_id = 3;

-- 9. Increase a selected book's price by 5%
UPDATE books
SET price = price * 1.05
WHERE book_id = 1;

-- 10. Delete a selected book
DELETE FROM books
WHERE book_id = 5;

-- 11. Count all books
SELECT COUNT(*) AS total_books
FROM books;

-- 12. Calculate average book price
SELECT ROUND(AVG(price), 2) AS average_price
FROM books;

-- 13. Count books by author
SELECT author, COUNT(*) AS total_books
FROM books
GROUP BY author;

-- 14. Insert an additional book
INSERT INTO books (book_id, title, author, price)
VALUES (5, 'Programming Part 2', 'Bipin', 600);

-- 15. Find authors who have written more than one book
SELECT author, COUNT(*) AS total_count
FROM books
GROUP BY author
HAVING COUNT(*) > 1;

-- 16. Find authors with more than one book
-- whose average book price is greater than 500
SELECT author,
       COUNT(*) AS total_books,
       AVG(price) AS average_price
FROM books
GROUP BY author
HAVING COUNT(*) > 1
   AND AVG(price) > 500;
