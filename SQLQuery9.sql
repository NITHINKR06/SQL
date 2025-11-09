-- ==============================================
-- INSURANCE MANAGEMENT SYSTEM DATABASE (ONE SHEET)
-- ==============================================

-- 1️⃣ CREATE TABLES
CREATE TABLE Customer (
    CustomerID  INT PRIMARY KEY,
    Name        VARCHAR(100) NOT NULL,
    Phone       VARCHAR(20),
    Email       VARCHAR(100),
    Address     VARCHAR(200)
);

CREATE TABLE Agent (
    AgentID     INT PRIMARY KEY,
    Name        VARCHAR(100) NOT NULL,
    Mobile      VARCHAR(20),
    Email       VARCHAR(100),
    Address     VARCHAR(200)
);

CREATE TABLE Policy (
    PolicyID    INT PRIMARY KEY,
    CustomerID  INT NOT NULL,
    AgentID     INT NOT NULL,
    PolicyType  VARCHAR(50),
    StartDate   DATE,
    EndDate     DATE,
    Premium     DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (AgentID) REFERENCES Agent(AgentID)
);

CREATE TABLE Claims (
    ClaimID     INT PRIMARY KEY,
    PolicyID    INT NOT NULL,
    ClaimDate   DATE,
    ClaimAmount DECIMAL(10,2),
    Status      VARCHAR(30),
    FOREIGN KEY (PolicyID) REFERENCES Policy(PolicyID)
);

CREATE TABLE Payments (
    PaymentID   INT PRIMARY KEY,
    PolicyID    INT NOT NULL,
    PaymentDate DATE,
    Amount      DECIMAL(10,2),
    Mode        VARCHAR(30),
    FOREIGN KEY (PolicyID) REFERENCES Policy(PolicyID)
);

-- ==============================================
-- 2️⃣ INSERT SAMPLE DATA
-- ==============================================

INSERT INTO Customer (CustomerID, Name, Phone, Email, Address) VALUES
(101, 'Ravi Sharma', '9876543210', 'ravi.sharma@mail.com', 'Pune'),
(102, 'Priya Verma', '9820098200', 'priya.verma@mail.com', 'Mumbai'),
(103, 'Ankit Singh', '9810098100', 'ankit.singh@mail.com', 'Delhi'),
(104, 'Meena Patel', '9800012345', 'meena.patel@mail.com', 'Ahmedabad');

INSERT INTO Agent (AgentID, Name, Mobile, Email, Address) VALUES
(201, 'Suresh Kumar', '9123456780', 'suresh.kumar@insure.com', 'Pune'),
(202, 'Neeta Rao', '9898989898', 'neeta.rao@insure.com', 'Mumbai'),
(203, 'Rohit Das', '9777777777', 'rohit.das@insure.com', 'Delhi');

INSERT INTO Policy (PolicyID, CustomerID, AgentID, PolicyType, StartDate, EndDate, Premium) VALUES
(301, 101, 201, 'Life Insurance', '2024-01-01', '2034-01-01', 50000.00),
(302, 102, 202, 'Car Insurance', '2024-06-10', '2025-06-09', 12000.00),
(303, 103, 203, 'Health Insurance', '2023-03-15', '2026-03-14', 25000.00),
(304, 104, 202, 'Home Insurance', '2024-02-01', '2029-02-01', 18000.00);

INSERT INTO Claims (ClaimID, PolicyID, ClaimDate, ClaimAmount, Status) VALUES
(401, 302, '2024-07-15', 45000.00, 'Approved'),
(402, 303, '2024-08-10', 15000.00, 'Pending'),
(403, 304, '2024-05-12', 10000.00, 'Rejected');

INSERT INTO Payments (PaymentID, PolicyID, PaymentDate, Amount, Mode) VALUES
(501, 301, '2024-01-02', 5000.00, 'Online'),
(502, 301, '2024-06-02', 5000.00, 'Cash'),
(503, 302, '2024-06-12', 12000.00, 'UPI'),
(504, 303, '2024-04-01', 8000.00, 'Card'),
(505, 304, '2024-02-10', 9000.00, 'Online');

-- ==============================================
-- 3️⃣ LAB QUERIES (Q1–Q8)
-- ==============================================

-- Q1. Display all the customers
SELECT * FROM Customer;

-- Q2. List all policies with customer and agent details
SELECT p.PolicyID, p.PolicyType, p.StartDate, p.EndDate, 
       c.Name AS CustomerName, a.Name AS AgentName
FROM Policy p
JOIN Customer c ON p.CustomerID = c.CustomerID
JOIN Agent a ON p.AgentID = a.AgentID;

-- Q3. Find all claims that are approved
SELECT c.Name AS CustomerName, p.PolicyType, cl.Status
FROM Claims cl
JOIN Policy p ON cl.PolicyID = p.PolicyID
JOIN Customer c ON p.CustomerID = c.CustomerID
WHERE cl.Status = 'Approved';

-- Q4. Find policies that will expire within this year (2025)
SELECT PolicyID, PolicyType, EndDate
FROM Policy
WHERE YEAR(EndDate) = 2025;

-- (For PostgreSQL use: WHERE EXTRACT(YEAR FROM EndDate) = 2025;)

-- Q5. Count number of customers for each policy type
SELECT PolicyType, COUNT(DISTINCT CustomerID) AS TotalCustomers
FROM Policy
GROUP BY PolicyType;

-- Q6. Find total amount collected as premium per agent
SELECT a.Name AS AgentName, SUM(p.Premium) AS TotalPremium
FROM Policy p
JOIN Agent a ON p.AgentID = a.AgentID
GROUP BY a.Name;

-- Q7. Display claim details along with customer and policy type
SELECT c.Name AS CustomerName, p.PolicyType, 
       cl.ClaimDate, cl.ClaimAmount, cl.Status
FROM Claims cl
JOIN Policy p ON cl.PolicyID = p.PolicyID
JOIN Customer c ON p.CustomerID = c.CustomerID;

-- Q8. Find customers who are paying through Online mode
SELECT DISTINCT c.Name, c.Email, py.Mode
FROM Payments py
JOIN Policy p ON py.PolicyID = p.PolicyID
JOIN Customer c ON p.CustomerID = c.CustomerID
WHERE py.Mode = 'Online';

-- ==============================================
-- END OF INSURANCE MANAGEMENT SYSTEM SCRIPT
-- ==============================================
