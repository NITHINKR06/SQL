-- ======================================================
-- DEALER MANAGEMENT SYSTEM
-- ======================================================

-- 1️⃣ CREATE TABLES
CREATE TABLE Dealer (
    DealerID INT PRIMARY KEY,
    DealerName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE Product (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    StockQty INT
);

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    City VARCHAR(50),
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE DealerProduct (
    DealerID INT NOT NULL,
    ProductID INT NOT NULL,
    SupplyPrice DECIMAL(10,2),
    PRIMARY KEY (DealerID, ProductID),
    FOREIGN KEY (DealerID) REFERENCES Dealer(DealerID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    DealerID INT NOT NULL,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    FOREIGN KEY (DealerID) REFERENCES Dealer(DealerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

-- ======================================================
-- 2️⃣ INSERT SAMPLE DATA
-- ======================================================

-- Dealers
INSERT INTO Dealer (DealerID, DealerName, City, Phone, Email) VALUES
(1, 'Global Distributors', 'Mumbai', '9820012345', 'info@globaldist.com'),
(2, 'TechLine Suppliers', 'Delhi', '9810099999', 'contact@techline.in'),
(3, 'Green Mart', 'Bangalore', '9900012345', 'sales@greenmart.com');

-- Products
INSERT INTO Product (ProductID, ProductName, Category, Price, StockQty) VALUES
(101, 'Laptop HP 15s', 'Electronics', 52000.00, 30),
(102, 'Printer Canon G3010', 'Electronics', 12500.00, 20),
(103, 'Air Conditioner LG 1.5T', 'Home Appliance', 42000.00, 15),
(104, 'LED TV Samsung 43"', 'Home Appliance', 38000.00, 10),
(105, 'Washing Machine IFB 6kg', 'Home Appliance', 24000.00, 12);

-- Customers
INSERT INTO Customer (CustomerID, CustomerName, City, Phone, Email) VALUES
(201, 'Ravi Sharma', 'Pune', '9876543210', 'ravi.sharma@mail.com'),
(202, 'Anita Rao', 'Chennai', '9888887777', 'anita.rao@mail.com'),
(203, 'Kunal Mehta', 'Delhi', '9898989898', 'kunal.mehta@mail.com');

-- Dealer Product Mapping
INSERT INTO DealerProduct (DealerID, ProductID, SupplyPrice) VALUES
(1, 101, 48000.00),
(1, 102, 11000.00),
(2, 103, 39000.00),
(2, 104, 35000.00),
(3, 105, 22000.00);

-- Orders
INSERT INTO Orders (OrderID, CustomerID, DealerID, OrderDate) VALUES
(301, 201, 1, '2024-08-10'),
(302, 202, 2, '2024-08-12'),
(303, 203, 1, '2024-08-14');

-- Order Details
INSERT INTO OrderDetails (OrderDetailID, OrderID, ProductID, Quantity) VALUES
(401, 301, 101, 1),
(402, 301, 102, 1),
(403, 302, 103, 1),
(404, 303, 104, 2),
(405, 303, 101, 1);

-- ======================================================
-- 3️⃣ SELECT QUERIES (LAB QUESTIONS)
-- ======================================================

-- 1. Display all dealers
SELECT * FROM Dealer;

-- 2. Display all products
SELECT * FROM Product;

-- 3. List all the products supplied by dealers from Bangalore
SELECT d.DealerID, d.DealerName, p.ProductID, p.ProductName, dp.SupplyPrice
FROM Dealer d
JOIN DealerProduct dp ON d.DealerID = dp.DealerID
JOIN Product p ON dp.ProductID = p.ProductID
WHERE d.City = 'Bangalore';

-- 4. Show all orders with customer and dealer details
SELECT o.OrderID, o.OrderDate, c.CustomerName, d.DealerName
FROM Orders o
JOIN Customer c ON o.CustomerID = c.CustomerID
JOIN Dealer d ON o.DealerID = d.DealerID;

-- 5. Find total number of products sold by each dealer
SELECT d.DealerID, d.DealerName, SUM(od.Quantity) AS TotalProductsSold
FROM Dealer d
JOIN Orders o ON d.DealerID = o.DealerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY d.DealerID, d.DealerName;

-- 6. Display product name and number of times ordered
SELECT p.ProductName, COUNT(od.OrderID) AS TimesOrdered
FROM Product p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductName;

-- 7. Find the most expensive product
SELECT ProductID, ProductName, Price
FROM Product
WHERE Price = (SELECT MAX(Price) FROM Product);

-- 8. Display total sales amount per dealer (Price * Quantity)
SELECT d.DealerID, d.DealerName, SUM(p.Price * od.Quantity) AS TotalSales
FROM Dealer d
JOIN Orders o ON d.DealerID = o.DealerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Product p ON od.ProductID = p.ProductID
GROUP BY d.DealerID, d.DealerName;
