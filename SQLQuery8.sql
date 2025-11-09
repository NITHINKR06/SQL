-- ======================================================
--  MANAGEMENT SYSTEM
-- ======================================================

CREATE TABLE Customer (
    CustomerID   INT PRIMARY KEY,
    Name         VARCHAR(100) NOT NULL,
    City         VARCHAR(80),
    Phone        VARCHAR(20),
    Email        VARCHAR(100)
);

-- 2️⃣ Supplier Table
CREATE TABLE Supplier (
    SupplierID   INT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    City         VARCHAR(80),
    Phone        VARCHAR(20),
    Email        VARCHAR(100)
);

-- 3️⃣ Product Table
CREATE TABLE Product (
    ProductID    INT PRIMARY KEY,
    ProductName  VARCHAR(100) NOT NULL,
    UnitPrice    DECIMAL(10,2),
    StockQty     INT,
    SupplierID   INT,
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID)
);

-- 4️⃣ Orders Table
CREATE TABLE Orders (
    OrderID      INT PRIMARY KEY,
    CustomerID   INT NOT NULL,
    OrderDate    DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- 5️⃣ OrderDetails Table (Many-to-Many between Orders and Product)
CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID       INT NOT NULL,
    ProductID     INT NOT NULL,
    Quantity      INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

-- ==============================================
-- SAMPLE DATA (INSERTS)
-- ==============================================

-- Customers
INSERT INTO Customer (CustomerID, Name, City, Phone, Email)
VALUES
(1, 'Rahul Sharma', 'Pune', '9876543210', 'rahul@mail.com'),
(2, 'Anita Rao', 'Mumbai', '9820098200', 'anita@mail.com'),
(3, 'Kunal Mehta', 'Delhi', '9810098100', 'kunal@mail.com');

-- Suppliers
INSERT INTO Supplier (SupplierID, SupplierName, City, Phone, Email)
VALUES
(10, 'Global Distributors', 'Mumbai', '9820012345', 'global@supplies.com'),
(11, 'TechLine Traders', 'Delhi', '9810088888', 'techline@dealer.com');

-- Products
INSERT INTO Product (ProductID, ProductName, UnitPrice, StockQty, SupplierID)
VALUES
(101, 'HP Laptop 15s', 52000.00, 25, 10),
(102, 'Canon Printer G3010', 12500.00, 40, 10),
(103, 'LG Monitor 24"', 14500.00, 15, 11),
(104, 'Logitech Mouse', 800.00, 100, 11),
(105, 'Dell Keyboard', 1200.00, 60, 10);

-- Orders
INSERT INTO Orders (OrderID, CustomerID, OrderDate)
VALUES
(201, 1, '2024-08-01'),
(202, 2, '2024-08-03'),
(203, 3, '2024-08-05'),
(204, 1, '2024-08-10');

-- OrderDetails
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity)
VALUES
(301, 201, 101, 1),
(302, 201, 104, 2),
(303, 202, 102, 1),
(304, 203, 103, 1),
(305, 204, 101, 1),
(306, 204, 105, 1);

-- 1️⃣ Show all customers
SELECT * FROM Customer;

-- 2️⃣ Show all suppliers
SELECT * FROM Supplier;

-- Q1. List all the customers who placed their orders
SELECT DISTINCT c.CustomerID, c.Name
FROM Customer c
JOIN Orders o ON c.CustomerID = o.CustomerID;

-- Q2. Show products that were ordered more than once
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalOrdered
FROM OrderDetails od
JOIN Product p ON od.ProductID = p.ProductID
GROUP BY p.ProductID, p.ProductName
HAVING SUM(od.Quantity) > 1;

-- Q3. Show the most expensive product
SELECT ProductID, ProductName, UnitPrice
FROM Product
WHERE UnitPrice = (SELECT MAX(UnitPrice) FROM Product);

-- Q4. Show daily total sales
SELECT o.OrderDate, SUM(p.UnitPrice * od.Quantity) AS DailyTotalSale
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Product p ON od.ProductID = p.ProductID
GROUP BY o.OrderDate
ORDER BY o.OrderDate;

-- Q5. Show all orders with customer details
SELECT o.OrderID, o.OrderDate, c.CustomerID, c.Name, c.Email, c.City
FROM Orders o
JOIN Customer c ON o.CustomerID = c.CustomerID;

-- Q6. Show ordered details with product information
SELECT od.OrderDetailID, o.OrderID, c.Name AS CustomerName, 
       p.ProductName, p.UnitPrice, od.Quantity, 
       (p.UnitPrice * od.Quantity) AS TotalAmount
FROM OrderDetails od
JOIN Orders o ON od.OrderID = o.OrderID
JOIN Customer c ON o.CustomerID = c.CustomerID
JOIN Product p ON od.ProductID = p.ProductID;

-- Q7. Display products with stock less than 10
SELECT ProductID, ProductName, StockQty
FROM Product
WHERE StockQty < 10;

-- Q8. Display total quantity sold for each product
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalSold
FROM Product p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName;

-- Q9. Display all placed products in August 2024
SELECT o.OrderID, o.OrderDate, p.ProductID, p.ProductName, od.Quantity
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Product p ON od.ProductID = p.ProductID
WHERE MONTH(o.OrderDate) = 8 AND YEAR(o.OrderDate) = 2024;

-- (For PostgreSQL use: 
-- WHERE EXTRACT(MONTH FROM o.OrderDate) = 8 AND EXTRACT(YEAR FROM o.OrderDate) = 2024;)

-- Q10. Display total quantity sold for each product (alternate)
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalQtySold
FROM Product p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName;    