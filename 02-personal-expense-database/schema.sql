CREATE DATABASE IF NOT EXISTS personal_expenses_db;
USE personal_expenses_db;

CREATE TABLE IF NOT EXISTS expenses (
    exp_id INT PRIMARY KEY,
    exp_name VARCHAR(80),
    category VARCHAR(100),
    amount DECIMAL(10,2),
    exp_date DATE
);
