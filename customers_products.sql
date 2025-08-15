-- Create database
CREATE DATABASE CustomersProductsDB;
USE CustomersProductsDB;

-- Create tables
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    Country VARCHAR(50)
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT,
    OrderDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY AUTO_INCREMENT,
    OrderID INT,
    ProductID INT,
    Quantity INT,
    TotalPrice DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- Insert sample customers
INSERT INTO Customers (Name, Email, City, Country) VALUES
('Amit Sharma', 'amit@example.com', 'Mumbai', 'India'),
('Sarah Lee', 'sarah@example.com', 'London', 'UK'),
('John Smith', 'john@example.com', 'New York', 'USA'),
('Priya Singh', 'priya@example.com', 'Delhi', 'India');

-- Insert sample products
INSERT INTO Products (Name, Category, Price, Stock) VALUES
('Laptop', 'Electronics', 60000, 50),
('Smartphone', 'Electronics', 30000, 100),
('Shoes', 'Fashion', 2000, 200),
('Watch', 'Fashion', 5000, 150);

-- Insert orders
INSERT INTO Orders (CustomerID, OrderDate) VALUES
(1, '2025-08-01'),
(2, '2025-08-02'),
(3, '2025-08-03');

-- Insert order details
INSERT INTO OrderDetails (OrderID, ProductID, Quantity, TotalPrice) VALUES
(1, 1, 1, 60000),
(1, 3, 2, 4000),
(2, 2, 1, 30000),
(3, 4, 1, 5000);
