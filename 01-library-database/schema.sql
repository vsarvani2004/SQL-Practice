CREATE DATABASE IF NOT EXISTS library_db;

USE library_db;

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(300),
    author VARCHAR(80),
    price DECIMAL(8,2)
);
