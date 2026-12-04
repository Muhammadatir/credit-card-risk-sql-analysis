CREATE DATABASE IF NOT EXISTS credit_risk_db;
USE credit_risk_db;

-- 1. Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    city VARCHAR(50),
    annual_income INT,
    credit_score INT
);

-- 2. Credit Cards Table
CREATE TABLE cards (
    card_id INT PRIMARY KEY,
    customer_id INT,
    card_tier VARCHAR(20), -- 'Silver', 'Gold', 'Platinum'
    credit_limit DECIMAL(10, 2),
    current_balance DECIMAL(10, 2),
    days_past_due INT DEFAULT 0, -- 0 = On Time, 30/60/90 = Delinquent
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 3. Transactions Table
CREATE TABLE transactions (
    txn_id INT PRIMARY KEY,
    card_id INT,
    txn_date DATE,
    merchant_category VARCHAR(50),
    amount DECIMAL(10, 2),
    status VARCHAR(20), -- 'Approved', 'Declined'
    FOREIGN KEY (card_id) REFERENCES cards(card_id)
);

-- Insert Sample Customers
INSERT INTO customers VALUES
(1, 'Aarav Sharma', 'Hyderabad', 850000, 760),
(2, 'Sneha Reddy', 'Bengaluru', 1200000, 810),
(3, 'Rohan Verma', 'Mumbai', 450000, 620),
(4, 'Fatima Khan', 'Hyderabad', 950000, 740),
(5, 'Vikram Joshi', 'Delhi', 600000, 580),
(6, 'Meera Nair', 'Chennai', 1100000, 790);

-- Insert Sample Cards
INSERT INTO cards VALUES
(101, 1, 'Gold', 100000.00, 32000.00, 0),
(102, 2, 'Platinum', 250000.00, 45000.00, 0),
(103, 3, 'Silver', 50000.00, 44000.00, 60),
(104, 4, 'Gold', 120000.00, 0.00, 0),
(105, 5, 'Silver', 40000.00, 38000.00, 90),
(106, 6, 'Platinum', 200000.00, 70000.00, 30);

-- Insert Sample Transactions
INSERT INTO transactions VALUES
(1001, 101, '2026-10-05', 'Electronics', 18000.00, 'Approved'),
(1002, 101, '2026-10-18', 'Groceries', 4500.00, 'Approved'),
(1003, 101, '2026-11-12', 'Dining', 9500.00, 'Approved'),
(1004, 102, '2026-10-10', 'Travel', 30000.00, 'Approved'),
(1005, 102, '2026-11-15', 'Apparel', 15000.00, 'Approved'),
(1006, 103, '2026-10-02', 'Electronics', 29000.00, 'Approved'),
(1007, 103, '2026-10-25', 'Dining', 15000.00, 'Approved'),
(1008, 103, '2026-11-20', 'Travel', 12000.00, 'Declined'),
(1009, 105, '2026-09-14', 'Electronics', 38000.00, 'Approved'),
(1010, 105, '2026-11-01', 'Groceries', 5000.00, 'Declined'),
(1011, 106, '2026-10-22', 'Apparel', 40000.00, 'Approved'),
(1012, 106, '2026-11-28', 'Dining', 30000.00, 'Approved');
