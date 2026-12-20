# Library Database

## Overview

Library Database is a beginner-level SQL practice project created using MySQL. It manages a collection of books and demonstrates fundamental database operations and SQL query-writing skills.
This project was developed as a hands-on learning exercise to practise creating databases and tables, inserting records, retrieving information, updating and deleting records, filtering, sorting and aggregating data.

## Database Structure

**Database:** `library_db`

**Table:** `books`

| Column | Data Type | Description |
|---|---|---|
| book_id | INT | Primary key identifying each book |
| title | VARCHAR(300) | Book title |
| author | VARCHAR(80) | Book author |
| price | DECIMAL(8,2) | Book price |

## Operations Implemented

- Created a database and selected it for use.
- Created the books table with a primary key.
- Inserted sample book records.
- Retrieved all books and searched by book ID.
- Filtered books using WHERE and BETWEEN.
- Sorted books using ORDER BY with ASC and DESC.
- Retrieved limited results using LIMIT.
- Updated book prices, including a percentage increase.
- Deleted a selected book.
- Calculated total book count and average price.
- Grouped books by author using GROUP BY.
- Filtered grouped results using HAVING.

## SQL Concepts Practised

- Database and table creation
- Primary keys
- INSERT, SELECT, UPDATE and DELETE
- WHERE and BETWEEN
- ORDER BY
- LIMIT
- COUNT() and AVG()
- GROUP BY
- HAVING
- Arithmetic expressions in UPDATE statements

## Technologies Used

- MySQL
- MySQL Workbench

## Project Files

- `schema.sql` — database and table creation.
- `insert_data.sql` — sample book records.
- `queries.sql` — SQL operations and practice queries.

## How to Run

1. Open MySQL Workbench and connect to your MySQL server.
2. Execute `schema.sql`.
3. Execute `insert_data.sql`.
4. Execute `queries.sql` once against the initial dataset.
5. Inspect the results in the query output grids.

For a fresh run, reset the database before executing the scripts again because the query file contains UPDATE and DELETE operations.

## Learning Objective

The objective of this project was to develop practical confidence in SQL fundamentals through a small, realistic database exercise. It is a learning project and not intended to represent a production-ready library management system.
