-- 1. Total sales per product
SELECT p.Name, SUM(od.Quantity) AS UnitsSold, SUM(od.TotalPrice) AS Revenue
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY p.Name
ORDER BY Revenue DESC;

-- 2. Top customers by spend
SELECT c.Name, SUM(od.TotalPrice) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY c.Name
ORDER BY TotalSpent DESC
LIMIT 5;

-- 3. Low stock alert
SELECT Name, Stock
FROM Products
WHERE Stock < 20;

-- 4. Monthly sales trend
SELECT DATE_FORMAT(OrderDate, '%Y-%m') AS Month, SUM(od.TotalPrice) AS MonthlyRevenue
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY Month;

-- 5. Most popular product category
SELECT Category, SUM(od.Quantity) AS TotalUnits
FROM Products p
JOIN OrderDetails od ON p.ProductID = od.ProductID
GROUP BY Category
ORDER BY TotalUnits DESC;
