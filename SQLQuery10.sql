-- ==============================================
-- BANK MANAGEMENT SYSTEM (SQL SERVER - corrected)
-- ==============================================

-- 1. CREATE TABLES
CREATE TABLE Customer (
    CustomerID   INT PRIMARY KEY,
    Name         VARCHAR(100) NOT NULL,
    DOB          DATE,
    Phone        VARCHAR(20),
    Email        VARCHAR(100),
    Address      VARCHAR(200)
);


CREATE TABLE Account (
    AccountID    INT PRIMARY KEY,
    CustomerID   INT NOT NULL,
    Branch       VARCHAR(100),
    AccType      VARCHAR(50),
    OpenDate     DATE,
    Balance      DECIMAL(12,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


-- NOTE: use "Transactions" (plural) to avoid reserved-keyword conflict
CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID     INT NOT NULL,
    TranType      VARCHAR(20), -- 'Deposit' or 'Withdraw'
    TranDate      DATE,
    Amount        DECIMAL(12,2),
    FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
);


CREATE TABLE Loan (
    LoanID       INT PRIMARY KEY,
    CustomerID   INT NOT NULL,
    LoanType     VARCHAR(50),
    LoanAmt      DECIMAL(12,2),
    StartDate    DATE,
    DueDate      DATE,
    Interest     DECIMAL(5,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);


CREATE TABLE Staff (
    StaffID      INT PRIMARY KEY,
    Name         VARCHAR(100),
    Dept         VARCHAR(80),
    Salary       DECIMAL(12,2),
    JoinDate     DATE
);


-- 2. INSERT SAMPLE DATA
INSERT INTO Customer (CustomerID, Name, DOB, Phone, Email, Address) VALUES
(101, 'Ravi Sharma', '1990-04-15', '9876543210', 'ravi@mail.com', 'Pune'),
(102, 'Priya Verma', '1988-11-22', '9820098200', 'priya@mail.com', 'Mumbai'),
(103, 'Ankit Singh', '1995-07-10', '9810098100', 'ankit@mail.com', 'Delhi');


INSERT INTO Account (AccountID, CustomerID, Branch, AccType, OpenDate, Balance) VALUES
(201, 101, 'Pune Branch', 'Savings', '2020-01-05', 80000),
(202, 102, 'Mumbai Branch', 'Current', '2021-03-10', 120000),
(203, 103, 'Delhi Branch', 'Savings', '2022-02-15', 60000);


INSERT INTO Transactions (TransactionID, AccountID, TranType, TranDate, Amount) VALUES
(301, 201, 'Deposit', '2024-08-10', 20000),
(302, 201, 'Withdraw', '2024-09-05', 5000),
(303, 202, 'Deposit', '2024-09-10', 15000),
(304, 203, 'Deposit', '2024-09-20', 10000),
(305, 203, 'Withdraw', '2024-09-25', 2000);


INSERT INTO Loan (LoanID, CustomerID, LoanType, LoanAmt, StartDate, DueDate, Interest) VALUES
(401, 101, 'Home Loan', 500000, '2023-03-15', '2033-03-15', 7.5),
(402, 102, 'Car Loan', 300000, '2024-01-10', '2029-01-10', 9.0),
(403, 103, 'Education Loan', 200000, '2024-04-05', '2030-04-05', 8.0);


INSERT INTO Staff (StaffID, Name, Dept, Salary, JoinDate) VALUES
(501, 'Neeta Rao', 'Accounts', 55000, '2018-06-12'),
(502, 'Rohit Desai', 'Loans', 60000, '2019-01-23');


-- 3. LAB QUERIES (SQL Server syntax)
-- Q1. Display all customers
SELECT * FROM Customer;


-- Q2. Customers who have more than one account
SELECT c.CustomerID, c.Name, COUNT(a.AccountID) AS TotalAccounts
FROM Customer c
JOIN Account a ON c.CustomerID = a.CustomerID
GROUP BY c.CustomerID, c.Name
HAVING COUNT(a.AccountID) > 1;


-- Q3. Account details for a specific customer (e.g., CustomerID = 101)
SELECT * 
FROM Account
WHERE CustomerID = 101;


-- Q4. Transactions done in September 2024
SELECT *
FROM Transactions
WHERE YEAR(TranDate) = 2024 AND MONTH(TranDate) = 9;


-- Q5. Total deposit amount per account
SELECT AccountID, SUM(Amount) AS TotalDeposit
FROM Transactions
WHERE TranType = 'Deposit'
GROUP BY AccountID;


-- Q6. Highest transaction amount
SELECT MAX(Amount) AS HighestTransaction FROM Transactions;


-- Q7. All loan details by customers
SELECT c.CustomerID, c.Name, l.LoanID, l.LoanType, l.LoanAmt
FROM Customer c
JOIN Loan l ON c.CustomerID = l.CustomerID;


-- Q8. Customers who have both a loan and an account
SELECT DISTINCT c.CustomerID, c.Name
FROM Customer c
JOIN Loan l ON c.CustomerID = l.CustomerID
JOIN Account a ON c.CustomerID = a.CustomerID;

