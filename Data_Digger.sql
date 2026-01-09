
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Address VARCHAR(255)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10, 2),
    Stock INT
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    SubTotal DECIMAL(10, 2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

INSERT INTO Customers VALUES 
(1, 'Alice Johnson', 'alice@example.com', '123 Maple St'),
(2, 'Bob Smith', 'bob@example.com', '456 Oak Ave'),
(3, 'Charlie Brown', 'charlie@example.com', '789 Pine Rd'),
(4, 'Alice Williams', 'alicew@example.com', '321 Elm St'),
(5, 'David Jones', 'david@example.com', '654 Cedar Ln');

INSERT INTO Products VALUES 
(201, 'Laptop', 1200.00, 10),
(202, 'Mouse', 500.00, 50),
(203, 'Keyboard', 1500.00, 0),
(204, 'Monitor', 800.00, 20),
(205, 'Headphones', 300.00, 15);

INSERT INTO Orders VALUES 
(101, 1, '2023-10-01', 1700.00),
(102, 2, '2023-10-05', 800.00),
(103, 1, '2023-10-10', 50.00),
(104, 3, CURDATE(), 2500.00),
(105, 4, DATE_SUB(CURDATE(), INTERVAL 5 DAY), 600.00);

INSERT INTO OrderDetails VALUES 
(1, 101, 201, 1, 1200.00),
(2, 101, 202, 1, 500.00),
(3, 102, 204, 1, 800.00),
(4, 104, 202, 5, 2500.00),
(5, 105, 205, 2, 600.00);


SELECT * FROM Customers;
UPDATE Customers SET Address = '999 New Address Blvd' WHERE CustomerID = 2;
DELETE FROM Customers WHERE CustomerID = 5;
SELECT * FROM Customers WHERE Name LIKE '%Alice%';


SELECT * FROM Orders WHERE CustomerID = 1;
UPDATE Orders SET TotalAmount = 1750.00 WHERE OrderID = 101;
DELETE FROM Orders WHERE OrderID = 103;
SELECT * FROM Orders WHERE OrderDate >= DATE_SUB(CURDATE(), INTERVAL 30 DAY);
SELECT MAX(TotalAmount), MIN(TotalAmount), AVG(TotalAmount) FROM Orders;


SELECT * FROM Products ORDER BY Price DESC;
UPDATE Products SET Price = 550.00 WHERE ProductID = 202;
DELETE FROM Products WHERE Stock = 0;
SELECT * FROM Products WHERE Price BETWEEN 500 AND 2000;
SELECT MAX(Price), MIN(Price) FROM Products;


SELECT * FROM OrderDetails WHERE OrderID = 101;
SELECT SUM(SubTotal) FROM OrderDetails;
SELECT ProductID, SUM(Quantity) FROM OrderDetails GROUP BY ProductID ORDER BY SUM(Quantity) DESC LIMIT 3;
SELECT COUNT(*) FROM OrderDetails WHERE ProductID = 202;