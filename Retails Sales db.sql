USE RetailDB;
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(20),
    Gender ENUM('Male','Female','Other'),
    DOB DATE,
    City VARCHAR(50),
    Country VARCHAR(50),
    RegistrationDate DATE
);

INSERT INTO Customers 
(FirstName, LastName, Email, Phone, Gender, DOB, City, Country, RegistrationDate)
VALUES
('Ali', 'Ahmad', 'ali.ahmad@example.com', '03001234567', 'Male', '1995-05-12', 'Lahore', 'Pakistan', '2023-01-15'),
('Sara', 'Khan', 'sara.khan@example.com', '03012345678', 'Female', '1992-07-21', 'Karachi', 'Pakistan', '2023-02-10'),
('Omar', 'Malik', 'omar.malik@example.com', '03023456789', 'Male', '1988-03-18', 'Islamabad', 'Pakistan', '2023-03-12'),
('Fatima', 'Sheikh', 'fatima.sheikh@example.com', '03034567890', 'Female', '1990-09-25', 'Faisalabad', 'Pakistan', '2023-04-05'),
('Hassan', 'Raza', 'hassan.raza@example.com', '03045678901', 'Male', '1994-01-30', 'Multan', 'Pakistan', '2023-05-01'),
('Ayesha', 'Nawaz', 'ayesha.nawaz@example.com', '03056789012', 'Female', '1993-12-05', 'Quetta', 'Pakistan', '2023-05-20'),
('Bilal', 'Zafar', 'bilal.zafar@example.com', '03067890123', 'Male', '1989-08-14', 'Peshawar', 'Pakistan', '2023-06-18'),
('Noor', 'Hassan', 'noor.hassan@example.com', '03078901234', 'Female', '1996-11-11', 'Sialkot', 'Pakistan', '2023-07-09'),
('Danish', 'Iqbal', 'danish.iqbal@example.com', '03089012345', 'Male', '1991-04-22', 'Hyderabad', 'Pakistan', '2023-07-25'),
('Zainab', 'Akhtar', 'zainab.akhtar@example.com', '03090123456', 'Female', '1997-06-17', 'Rawalpindi', 'Pakistan', '2023-08-15'),
('Khalid', 'Mehmood', 'khalid.mehmood@example.com', '03101234567', 'Male', '1985-10-20', 'Gujranwala', 'Pakistan', '2023-09-01'),
('Sana', 'Ali', 'sana.ali@example.com', '03112345678', 'Female', '1998-02-09', 'Abbottabad', 'Pakistan', '2023-09-12'),
('Usman', 'Chaudhry', 'usman.chaudhry@example.com', '03123456789', 'Male', '1990-07-28', 'Bahawalpur', 'Pakistan', '2023-10-03'),
('Maryam', 'Javed', 'maryam.javed@example.com', '03134567890', 'Female', '1999-09-05', 'Sargodha', 'Pakistan', '2023-10-18'),
('Shahzad', 'Anwar', 'shahzad.anwar@example.com', '03145678901', 'Male', '1992-03-14', 'Rahim Yar Khan', 'Pakistan', '2023-11-01'),
('Iqra', 'Naeem', 'iqra.naeem@example.com', '03156789012', 'Female', '1996-12-24', 'Okara', 'Pakistan', '2023-11-20'),
('Adnan', 'Farooq', 'adnan.farooq@example.com', '03167890123', 'Male', '1987-01-10', 'Kasur', 'Pakistan', '2023-12-01'),
('Hina', 'Rashid', 'hina.rashid@example.com', '03178901234', 'Female', '1994-05-27', 'Mardan', 'Pakistan', '2023-12-15'),
('Imran', 'Yousaf', 'imran.yousaf@example.com', '03189012345', 'Male', '1993-08-19', 'Sukkur', 'Pakistan', '2024-01-05'),
('Rabia', 'Shahid', 'rabia.shahid@example.com', '03190123456', 'Female', '1995-11-30', 'Jhelum', 'Pakistan', '2024-01-20');

select * from Customers;

-- Categories
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY AUTO_INCREMENT,
    CategoryName VARCHAR(100) NOT NULL
);

INSERT INTO Categories (CategoryName)
VALUES 
('Beverages'),
('Snacks'),
('Dairy'),
('Bakery'),
('Frozen Foods'),
('Produce'),
('Meat'),
('Seafood');


-- Suppliers
CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY AUTO_INCREMENT,
    SupplierName VARCHAR(100),
    ContactName VARCHAR(100),
    Phone VARCHAR(20),
    City VARCHAR(50),
    Country VARCHAR(50)
);

INSERT INTO Suppliers (SupplierName, ContactName, Phone, City, Country)
VALUES
('Fresh Foods Ltd', 'Ahmed Raza', '03001234567', 'Lahore', 'Pakistan'),
('Healthy Choice', 'Sara Malik', '03012345678', 'Karachi', 'Pakistan'),
('Dairy Best', 'Omar Khan', '03023456789', 'Faisalabad', 'Pakistan'),
('Bake House', 'Fatima Sheikh', '03034567890', 'Islamabad', 'Pakistan'),
('Frozen Delights', 'Bilal Hussain', '03045678901', 'Multan', 'Pakistan');

INSERT INTO Suppliers (SupplierName, ContactName, Phone, City, Country)
VALUES
('Sunrise Foods', 'Zain Malik', '03056789012', 'Sialkot', 'Pakistan'),
('Fresh Dairy Farms', 'Hina Raza', '03067890123', 'Okara', 'Pakistan'),
('Bake Time', 'Shahid Iqbal', '03078901234', 'Rawalpindi', 'Pakistan'),
('Cool Frozen Foods', 'Usman Tariq', '03089012345', 'Hyderabad', 'Pakistan'),
('Golden Harvest', 'Sadia Mehmood', '03090123456', 'Quetta', 'Pakistan'),
('Healthy Farm Produce', 'Imran Ali', '03101234567', 'Peshawar', 'Pakistan'),
('Ocean Seafood', 'Nadia Khan', '03112345678', 'Karachi', 'Pakistan'),
('Spice World', 'Asif Hussain', '03123456789', 'Lahore', 'Pakistan'),
('Grain Mills', 'Rashid Ahmed', '03134567890', 'Faisalabad', 'Pakistan'),
('Veggie Fresh', 'Ayesha Khan', '03145678901', 'Multan', 'Pakistan'),
('Daily Dairy', 'Bilal Ahmad', '03156789012', 'Sargodha', 'Pakistan'),
('Sweet Treats', 'Maryam Javed', '03167890123', 'Islamabad', 'Pakistan'),
('Frozen Kingdom', 'Khalid Raza', '03178901234', 'Gujranwala', 'Pakistan'),
('Bread & Beyond', 'Farah Ali', '03189012345', 'Lahore', 'Pakistan'),
('Natural Organics', 'Adnan Sheikh', '03190123456', 'Abbottabad', 'Pakistan');

Select *from Suppliers;

-- 3. Products
CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    CategoryID INT,
    SupplierID INT,
    UnitPrice DECIMAL(10,2),
    StockQuantity INT,
    ReorderLevel INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

INSERT INTO Products (ProductName, CategoryID, SupplierID, UnitPrice, StockQuantity, ReorderLevel)
VALUES
('Basmati Rice 5kg', 1, 3, 1200.00, 50, 10),
('Wheat Flour 10kg', 1, 5, 850.00, 40, 8),
('Fresh Milk 1L', 2, 2, 180.00, 100, 20),
('Cheddar Cheese 500g', 2, 12, 550.00, 30, 5),
('Brown Bread', 3, 14, 120.00, 80, 15),
('White Bread', 3, 15, 100.00, 90, 15),
('Frozen Chicken 1kg', 4, 4, 950.00, 60, 12),
('Mutton 1kg', 4, 10, 1900.00, 25, 5),
('Fresh Apples 1kg', 5, 9, 350.00, 70, 10),
('Bananas 1 Dozen', 5, 11, 250.00, 60, 10),
('Potatoes 5kg', 6, 13, 450.00, 80, 15),
('Onions 5kg', 6, 8, 400.00, 85, 15),
('Cooking Oil 5L', 7, 1, 2800.00, 45, 8),
('Olive Oil 1L', 7, 18, 1200.00, 35, 5),
('Red Chili Powder 200g', 8, 7, 280.00, 50, 10),
('Black Pepper 100g', 8, 16, 350.00, 40, 8),
('Toothpaste 100ml', 9, 6, 180.00, 75, 15),
('Bath Soap 90g', 9, 17, 80.00, 120, 20),
('Shampoo 400ml', 10, 20, 550.00, 60, 10),
('Detergent Powder 2kg', 10, 19, 750.00, 55, 12);

select * from Products;


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    EmployeeID INT,
    OrderDate DATETIME,
    ShipDate DATETIME,
    Destination VARCHAR(100),
    Status ENUM('Pending','Shipped','Delivered','Cancelled'),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Orders (CustomerID, EmployeeID, OrderDate, ShipDate, Destination, Status)
VALUES
(1, 2, '2023-01-10 10:30:00', '2023-01-15 14:00:00', 'Lahore', 'Delivered'),
(2, 5, '2023-02-05 09:15:00', '2023-02-08 16:45:00', 'Karachi', 'Shipped'),
(3, 7, '2023-03-12 13:20:00', '2023-03-17 11:00:00', 'Islamabad', 'Delivered'),
(4, 1, '2023-04-02 15:40:00', '2023-04-06 10:00:00', 'Faisalabad', 'Pending'),
(5, 3, '2023-05-19 11:25:00', '2023-05-24 18:00:00', 'Multan', 'Delivered'),
(6, 4, '2023-06-08 12:10:00', '2023-06-12 09:30:00', 'Quetta', 'Shipped'),
(7, 6, '2023-07-01 17:50:00', '2023-07-05 13:00:00', 'Peshawar', 'Delivered'),
(8, 8, '2023-07-18 08:45:00', '2023-07-21 15:15:00', 'Sialkot', 'Cancelled'),
(9, 10, '2023-08-09 10:05:00', '2023-08-13 16:30:00', 'Hyderabad', 'Delivered'),
(10, 12, '2023-08-22 14:20:00', '2023-08-26 12:00:00', 'Rawalpindi', 'Shipped'),
(11, 9, '2023-09-14 16:00:00', '2023-09-18 11:15:00', 'Gujranwala', 'Delivered'),
(12, 11, '2023-10-01 09:45:00', '2023-10-04 13:00:00', 'Abbottabad', 'Pending'),
(13, 15, '2023-10-20 10:30:00', '2023-10-24 14:20:00', 'Bahawalpur', 'Shipped'),
(14, 13, '2023-11-05 11:15:00', '2023-11-09 17:00:00', 'Sargodha', 'Delivered'),
(15, 14, '2023-11-18 12:45:00', '2023-11-21 09:00:00', 'Rahim Yar Khan', 'Cancelled'),
(16, 16, '2023-12-02 15:30:00', '2023-12-06 12:30:00', 'Okara', 'Delivered'),
(17, 18, '2023-12-15 14:05:00', '2023-12-19 10:10:00', 'Kasur', 'Shipped'),
(18, 19, '2024-01-03 09:25:00', '2024-01-07 11:45:00', 'Mardan', 'Delivered'),
(19, 17, '2024-01-19 16:40:00', '2024-01-23 14:00:00', 'Sukkur', 'Pending'),
(20, 20, '2024-02-01 13:50:00', '2024-02-05 15:20:00', 'Jhelum', 'Delivered');

select * from Orders;

-- 8. Employees
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(20),
    JobTitle VARCHAR(50),
    HireDate DATE,
    ManagerID INT NULL
);

INSERT INTO Employees (FirstName, LastName, Email, Phone, JobTitle, HireDate, ManagerID)
VALUES
('Ali', 'Raza', 'ali.raza@example.com', '03001234567', 'Sales Manager', '2020-01-15', NULL),
('Sara', 'Khan', 'sara.khan@example.com', '03012345678', 'HR Specialist', '2019-03-20', 1),
('Omar', 'Malik', 'omar.malik@example.com', '03023456789', 'IT Support', '2021-07-12', 1),
('Fatima', 'Sheikh', 'fatima.sheikh@example.com', '03034567890', 'Finance Analyst', '2020-11-05', 2),
('Hassan', 'Raza', 'hassan.raza@example.com', '03045678901', 'Marketing Executive', '2018-09-30', 1),
('Ayesha', 'Nawaz', 'ayesha.nawaz@example.com', '03056789012', 'Data Analyst', '2021-06-18', 4),
('Bilal', 'Zafar', 'bilal.zafar@example.com', '03067890123', 'Operations Manager', '2017-08-25', NULL),
('Noor', 'Hassan', 'noor.hassan@example.com', '03078901234', 'Recruitment Officer', '2020-04-09', 2),
('Danish', 'Iqbal', 'danish.iqbal@example.com', '03089012345', 'Software Engineer', '2021-02-14', 3),
('Zainab', 'Akhtar', 'zainab.akhtar@example.com', '03090123456', 'Project Coordinator', '2019-05-10', 7),
('Khalid', 'Mehmood', 'khalid.mehmood@example.com', '03101234567', 'Regional Manager', '2016-07-22', NULL),
('Sana', 'Ali', 'sana.ali@example.com', '03112345678', 'Admin Officer', '2020-09-12', 11),
('Usman', 'Chaudhry', 'usman.chaudhry@example.com', '03123456789', 'Business Analyst', '2019-12-03', 4),
('Maryam', 'Javed', 'maryam.javed@example.com', '03134567890', 'HR Assistant', '2021-01-05', 2),
('Shahzad', 'Anwar', 'shahzad.anwar@example.com', '03145678901', 'Accountant', '2018-03-14', 4),
('Iqra', 'Naeem', 'iqra.naeem@example.com', '03156789012', 'Graphic Designer', '2021-10-20', 5),
('Adnan', 'Farooq', 'adnan.farooq@example.com', '03167890123', 'Customer Service Rep', '2020-06-01', 7),
('Hina', 'Rashid', 'hina.rashid@example.com', '03178901234', 'Training Officer', '2019-02-17', 11),
('Imran', 'Yousaf', 'imran.yousaf@example.com', '03189012345', 'Supply Chain Manager', '2017-11-19', NULL),
('Rabia', 'Shahid', 'rabia.shahid@example.com', '03190123456', 'Executive Assistant', '2021-08-30', 19);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    TotalPrice DECIMAL(12,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
) ENGINE=InnoDB;

INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice, TotalPrice)
VALUES
(1, 1, 5, 250.00, 1250.00),
(1, 3, 2, 500.00, 1000.00),
(2, 2, 3, 300.00, 900.00),
(2, 5, 1, 450.00, 450.00),
(3, 4, 4, 150.00, 600.00),
(4, 7, 6, 200.00, 1200.00),
(5, 6, 2, 350.00, 700.00),
(6, 8, 3, 275.00, 825.00),
(7, 9, 5, 400.00, 2000.00),
(8, 10, 7, 150.00, 1050.00),
(9, 11, 3, 220.00, 660.00),
(10, 12, 2, 600.00, 1200.00),
(11, 13, 4, 320.00, 1280.00),
(12, 14, 1, 500.00, 500.00),
(13, 15, 8, 100.00, 800.00),
(14, 16, 2, 700.00, 1400.00),
(15, 17, 5, 450.00, 2250.00),
(16, 18, 3, 375.00, 1125.00),
(17, 19, 6, 280.00, 1680.00),
(18, 20, 2, 650.00, 1300.00);

select * from OrderDetails;

-- 7. Payments
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    PaymentDate DATETIME,
    PaymentMethod ENUM('Cash','Credit Card','Bank Transfer','Online'),
    Amount DECIMAL(12,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- Insert 20 sample records into Payments
INSERT INTO Payments (OrderID, PaymentDate, PaymentMethod, Amount)
VALUES
(1,  '2024-09-16 10:30:00', 'Credit Card',   299.99),
(2,  '2024-09-17 15:45:00', 'Cash',          89.50),
(3,  '2024-09-18 12:10:00', 'Online',        450.00),
(4,  '2024-09-19 09:20:00', 'Bank Transfer', 1200.75),
(5,  '2024-09-20 18:00:00', 'Credit Card',   650.25),
(6,  '2024-09-21 14:50:00', 'Cash',          49.99),
(7,  '2024-09-22 11:30:00', 'Online',        220.00),
(8,  '2024-09-23 16:15:00', 'Bank Transfer', 1800.00),
(9,  '2024-09-24 10:40:00', 'Credit Card',   325.75),
(10, '2024-09-25 19:05:00', 'Cash',          75.00),
(11, '2024-09-26 13:25:00', 'Online',        560.40),
(12, '2024-09-27 17:10:00', 'Credit Card',   410.99),
(13, '2024-09-28 08:45:00', 'Cash',          99.99),
(14, '2024-09-29 20:15:00', 'Bank Transfer', 1450.00),
(15, '2024-09-30 11:00:00', 'Online',        300.25),
(16, '2024-10-01 14:30:00', 'Credit Card',   789.50),
(17, '2024-10-02 09:10:00', 'Cash',          150.00),
(18, '2024-10-03 18:50:00', 'Online',        920.75),
(19, '2024-10-04 10:20:00', 'Credit Card',   1100.00),
(20, '2024-10-05 15:40:00', 'Bank Transfer', 2500.00);

select * from Payments;

-- Get customer info with their orders.

SELECT 
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    c.City,
    o.OrderID,
    o.OrderDate,
    o.Status
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;


-- Show which employee handled each order.

SELECT 
    o.OrderID,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    e.JobTitle,
    o.OrderDate,
    o.Status
FROM Orders o
INNER JOIN Employees e ON o.EmployeeID = e.EmployeeID;

-- View orders and related payments.

SELECT 
    o.OrderID,
    o.OrderDate,
    p.PaymentID,
    p.PaymentDate,
    p.PaymentMethod,
    p.Amount
FROM Orders o
INNER JOIN Payments p ON o.OrderID = p.OrderID;

-- Show what products were ordered and their quantities.

SELECT 
    o.OrderID,
    c.FirstName AS Customer,
    p.ProductName,
    od.Quantity,
    od.UnitPrice,
    od.TotalPrice
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID;

-- Know each product’s supplier and category.

SELECT 
    p.ProductID,
    p.ProductName,
    c.CategoryName,
    s.SupplierName,
    s.City AS SupplierCity,
    p.UnitPrice,
    p.StockQuantity
FROM Products p
INNER JOIN Categories c ON p.CategoryID = c.CategoryID
INNER JOIN Suppliers s ON p.SupplierID = s.SupplierID;

-- Complete joined view to understand full transaction details.

SELECT 
    o.OrderID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    pmt.PaymentMethod,
    pr.ProductName,
    od.Quantity,
    od.TotalPrice,
    o.Status,
    o.OrderDate,
    pmt.PaymentDate,
    pmt.Amount
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products pr ON od.ProductID = pr.ProductID
INNER JOIN Payments pmt ON o.OrderID = pmt.OrderID
ORDER BY o.OrderID;

-- Which employee processed which order and payment?

SELECT 
    e.EmployeeID,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    o.OrderID,
    o.Status,
    p.PaymentID,
    p.PaymentMethod,
    p.Amount
FROM Employees e
INNER JOIN Orders o ON e.EmployeeID = o.EmployeeID
INNER JOIN Payments p ON o.OrderID = p.OrderID;

-- Customers from Lahore sorted by registration date (latest first)
SELECT FirstName, LastName, City, RegistrationDate
FROM Customers
WHERE City = 'Lahore'
ORDER BY RegistrationDate DESC
LIMIT 5;

-- Orders that are still pending
SELECT OrderID, CustomerID, Status, OrderDate
FROM Orders
WHERE Status = 'Pending'
ORDER BY OrderDate;

-- Total sales per customer
SELECT c.FirstName, c.LastName, SUM(od.TotalPrice) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY c.CustomerID
HAVING SUM(od.TotalPrice) > 2000;

-- Top 5 products by total quantity sold
SELECT p.ProductName, SUM(od.Quantity) AS TotalSold
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductID
ORDER BY TotalSold DESC
LIMIT 5;

-- Total amount received by payment method
SELECT PaymentMethod, SUM(Amount) AS TotalAmount
FROM Payments
GROUP BY PaymentMethod;

-- Orders fully paid above PKR 1000
SELECT p.OrderID, p.Amount, o.Status
FROM Payments p
JOIN Orders o ON p.OrderID = o.OrderID
WHERE p.Amount > 1000
ORDER BY p.Amount DESC;

-- List of employees and their managers
SELECT 
    e.FirstName AS Employee,
    m.FirstName AS Manager
FROM Employees e
LEFT JOIN Employees m ON e.ManagerID = m.EmployeeID
ORDER BY Manager;

-- Orders handled by each employee
SELECT e.FirstName, e.LastName, COUNT(o.OrderID) AS TotalOrders
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
GROUP BY e.EmployeeID
ORDER BY TotalOrders DESC;

-- Total number of products by supplier
SELECT s.SupplierName, COUNT(p.ProductID) AS ProductCount
FROM Suppliers s
JOIN Products p ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierID;

-- Average unit price by category
SELECT c.CategoryName, ROUND(AVG(p.UnitPrice),2) AS AvgPrice
FROM Categories c
JOIN Products p ON c.CategoryID = p.CategoryID
GROUP BY c.CategoryID;

-- Orders placed in the last 90 days
SELECT OrderID, OrderDate, Status
FROM Orders
WHERE OrderDate >= CURDATE() - INTERVAL 90 DAY;

-- Monthly revenue trend
SELECT 
    DATE_FORMAT(PaymentDate, '%Y-%m') AS Month,
    SUM(Amount) AS TotalRevenue
FROM Payments
GROUP BY Month
ORDER BY Month;

-- Customers who spent above the average total spending
SELECT c.FirstName, c.LastName
FROM Customers c
WHERE c.CustomerID IN (
    SELECT o.CustomerID
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    GROUP BY o.CustomerID
    HAVING SUM(od.TotalPrice) > (
        SELECT AVG(TotalSpent)
        FROM (
            SELECT SUM(od2.TotalPrice) AS TotalSpent
            FROM Orders o2
            JOIN OrderDetails od2 ON o2.OrderID = od2.OrderID
            GROUP BY o2.CustomerID
        ) AS avg_data
    )
);

-- Top 3 customers with the highest payments
SELECT c.FirstName, c.LastName, SUM(p.Amount) AS TotalPaid
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Payments p ON o.OrderID = p.OrderID
GROUP BY c.CustomerID
ORDER BY TotalPaid DESC
LIMIT 3;

-- Category-wise total revenue
SELECT c.CategoryName, SUM(od.TotalPrice) AS TotalRevenue
FROM Categories c
JOIN Products p ON c.CategoryID = p.CategoryID
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY c.CategoryName
ORDER BY TotalRevenue DESC;

-- Check for missing or duplicate customer IDs
SELECT 
    CustomerID, 
    COUNT(*) AS Count
FROM Customers
GROUP BY CustomerID
HAVING COUNT(*) > 1 OR CustomerID IS NULL;

-- Find orders with NULL or invalid payment entries
SELECT o.OrderID, o.Status
FROM Orders o
LEFT JOIN Payments p ON o.OrderID = p.OrderID
WHERE p.PaymentID IS NULL OR p.Amount <= 0;


-- Daily, Weekly, and Monthly Revenue Summary
SELECT 
    DATE(p.PaymentDate) AS Date,
    WEEK(p.PaymentDate) AS Week,
    MONTH(p.PaymentDate) AS Month,
    SUM(p.Amount) AS TotalRevenue
FROM Payments p
GROUP BY Date, Week, Month
ORDER BY Date DESC;

-- Customer Lifetime Value (CLV)
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    SUM(od.TotalPrice) AS TotalSpent,
    COUNT(DISTINCT o.OrderID) AS OrdersCount,
    ROUND(SUM(od.TotalPrice) / COUNT(DISTINCT o.OrderID), 2) AS AvgOrderValue
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY c.CustomerID
ORDER BY TotalSpent DESC;

-- Daily, Weekly, and Monthly Revenue Summary
SELECT 
    DATE(p.PaymentDate) AS Date,
    WEEK(p.PaymentDate) AS Week,
    MONTH(p.PaymentDate) AS Month,
    SUM(p.Amount) AS TotalRevenue
FROM Payments p
GROUP BY Date, Week, Month
ORDER BY Date DESC;

-- Customer Lifetime Value (CLV)
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    SUM(od.TotalPrice) AS TotalSpent,
    COUNT(DISTINCT o.OrderID) AS OrdersCount,
    ROUND(SUM(od.TotalPrice) / COUNT(DISTINCT o.OrderID), 2) AS AvgOrderValue
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY c.CustomerID
ORDER BY TotalSpent DESC;

-- Product profitability
SELECT 
    p.ProductName,
    SUM(od.TotalPrice) AS TotalRevenue,
    SUM(od.Quantity) AS TotalUnitsSold,
    ROUND(SUM(od.TotalPrice) / SUM(od.Quantity), 2) AS AvgSellingPrice
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.ProductName
ORDER BY TotalRevenue DESC;

-- Category contribution to total revenue
SELECT 
    c.CategoryName,
    SUM(od.TotalPrice) AS CategoryRevenue,
    ROUND(SUM(od.TotalPrice) / (SELECT SUM(TotalPrice) FROM OrderDetails) * 100, 2) AS ContributionPercent
FROM Categories c
JOIN Products p ON c.CategoryID = p.CategoryID
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY c.CategoryName
ORDER BY CategoryRevenue DESC;

-- Sales per employee
SELECT 
    e.EmployeeID,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    COUNT(o.OrderID) AS TotalOrders,
    SUM(p.Amount) AS TotalSales
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN Payments p ON o.OrderID = p.OrderID
GROUP BY e.EmployeeID
ORDER BY TotalSales DESC;

-- Average order handling time per employee
SELECT 
    e.EmployeeID,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    ROUND(AVG(TIMESTAMPDIFF(HOUR, o.OrderDate, p.PaymentDate)), 2) AS AvgHandlingHours
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN Payments p ON o.OrderID = p.OrderID
GROUP BY e.EmployeeID
ORDER BY AvgHandlingHours;


-- Recency, Frequency, Monetary (RFM) segmentation
SELECT 
    c.CustomerID,
    CONCAT(c.FirstName, ' ', c.LastName) AS CustomerName,
    DATEDIFF(CURDATE(), MAX(o.OrderDate)) AS Recency,
    COUNT(o.OrderID) AS Frequency,
    SUM(p.Amount) AS Monetary
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN Payments p ON o.OrderID = p.OrderID
GROUP BY c.CustomerID
ORDER BY Monetary DESC;

-- Create view for Monthly Revenue Summary
CREATE OR REPLACE VIEW vw_MonthlyRevenue AS
SELECT 
    DATE_FORMAT(p.PaymentDate, '%Y-%m') AS Month,
    SUM(p.Amount) AS TotalRevenue
FROM Payments p
GROUP BY Month;

-- Create view for Employee Sales Summary
CREATE OR REPLACE VIEW vw_EmployeeSales AS
SELECT 
    e.EmployeeID,
    CONCAT(e.FirstName, ' ', e.LastName) AS EmployeeName,
    COUNT(o.OrderID) AS OrdersHandled,
    SUM(p.Amount) AS TotalSales
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN Payments p ON o.OrderID = p.OrderID
GROUP BY e.EmployeeID;

-- Month-over-Month Growth
SELECT 
    DATE_FORMAT(PaymentDate, '%Y-%m') AS Month,
    SUM(Amount) AS MonthlyRevenue,
    ROUND((SUM(Amount) - LAG(SUM(Amount)) OVER (ORDER BY DATE_FORMAT(PaymentDate, '%Y-%m'))) / 
          LAG(SUM(Amount)) OVER (ORDER BY DATE_FORMAT(PaymentDate, '%Y-%m')) * 100, 2) AS GrowthPercent
FROM Payments
GROUP BY Month;

-- Customer Retention Rate
SELECT 
    YEAR(OrderDate) AS Year,
    MONTH(OrderDate) AS Month,
    COUNT(DISTINCT CustomerID) AS ActiveCustomers,
    LAG(COUNT(DISTINCT CustomerID)) OVER (ORDER BY YEAR(OrderDate), MONTH(OrderDate)) AS PrevMonthCustomers,
    ROUND(COUNT(DISTINCT CustomerID) / LAG(COUNT(DISTINCT CustomerID)) OVER (ORDER BY YEAR(OrderDate), MONTH(OrderDate)) * 100, 2) AS RetentionRate
FROM Orders
GROUP BY Year, Month;

