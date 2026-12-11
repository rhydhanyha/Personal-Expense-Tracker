
CREATE DATABASE expense_tracker;

USE expense_tracker;

-- Create Users Table
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Create Categories Table
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL
);

-- Create Transactions Table
CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    description VARCHAR(150),
    amount DECIMAL(10,2) NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    transaction_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Insert User Details
INSERT INTO users (user_name, email)
VALUES
('Arun Kumar', 'arun@gmail.com'),
('Swetha Priya', 'swetha@gmail.com');

-- Insert Categories
INSERT INTO categories (category_name)
VALUES
('Food'),
('Travel'),
('Shopping'),
('Education'),
('Salary');

-- Insert Transactions
INSERT INTO transactions
(user_id, category_id, description, amount,
 transaction_type, transaction_date)
VALUES
(1, 5, 'Monthly Salary', 40000, 'Income', '2026-12-01'),
(1, 1, 'Food Expenses', 3000, 'Expense', '2026-12-02'),
(1, 3, 'Shopping', 7000, 'Expense', '2026-12-03'),
(1, 2, 'Travel Expenses', 5000, 'Expense', '2026-12-04');

-- Display All Transactions
SELECT * FROM transactions;

-- Display Income
SELECT SUM(amount) AS Total_Income
FROM transactions
WHERE transaction_type = 'Income';

-- Display Expenses
SELECT SUM(amount) AS Total_Expenses
FROM transactions
WHERE transaction_type = 'Expense';

-- Calculate Balance
SELECT
SUM(CASE
    WHEN transaction_type = 'Income' THEN amount
    ELSE -amount
END) AS Balance
FROM transactions;

-- Display Transaction Details Using JOIN
SELECT
u.user_name,
c.category_name,
t.description,
t.amount,
t.transaction_type,
t.transaction_date
FROM transactions t
INNER JOIN users u
ON t.user_id = u.user_id
INNER JOIN categories c
ON t.category_id = c.category_id;

-- Update Transaction
UPDATE transactions
SET amount = 3500
WHERE transaction_id = 2;

-- Delete Transaction
DELETE FROM transactions
WHERE transaction_id = 4;
