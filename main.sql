CREATE DATABASE Data_Transformer;

USE Data_Transformer;

CREATE TABLE Customers(
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(25) NOT NULL,
    Email VARCHAR(50) NOT NULL,
    RegistrationDate DATE NOT NULL
);

INSERT INTO Customers (FirstName, LastName, Email, RegistrationDate)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '2026-01-10'),
('Priya', 'Patel', 'priya@gmail.com', '2026-01-12'),
('Amit', 'Verma', 'amit@gmail.com', '2026-01-15'),
('Neha', 'Shah', 'neha@gmail.com', '2026-01-18'),
('Rohit', 'Mehta', 'rohit@gmail.com', '2026-01-20'),
('Karan', 'Joshi', 'karan@gmail.com', '2026-01-22'),
('Pooja', 'Desai', 'pooja@gmail.com', '2026-01-25'),
('Vikas', 'Yadav', 'vikas@gmail.com', '2026-02-01'),
('Anjali', 'Trivedi', 'anjali@gmail.com', '2026-02-05'),
('Harsh', 'Dave', 'harsh@gmail.com', '2026-02-10');

CREATE TABLE Orders(
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY(CustomerID) REFERENCES Customers(CustomerID)
);

INSERT INTO Orders (CustomerID, OrderDate, TotalAmount)
VALUES
(1, '2026-02-01', 2500.00),
(2, '2026-02-03', 4500.00),
(3, '2026-02-05', 1200.00),
(4, '2026-02-07', 3200.00),
(5, '2026-02-10', 5500.00),
(6, '2026-02-12', 1800.00),
(7, '2026-02-15', 6700.00),
(8, '2026-02-18', 2100.00),
(9, '2026-02-20', 3900.00),
(10, '2026-02-25', 4800.00);

CREATE TABLE Employees(
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(30) NOT NULL,
    Department VARCHAR(15) NOT NULL,
    HireDate DATE NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
);

INSERT INTO Employees (FirstName, LastName, Department, HireDate, Salary)
VALUES
('Raj', 'Sharma', 'IT', '2023-01-10', 35000.00),
('Priya', 'Patel', 'HR', '2022-05-15', 30000.00),
('Amit', 'Verma', 'Sales', '2024-02-20', 28000.00),
('Neha', 'Shah', 'Finance', '2021-08-12', 42000.00),
('Rohit', 'Mehta', 'IT', '2023-06-18', 38000.00),
('Karan', 'Joshi', 'Marketing', '2022-11-25', 32000.00),
('Pooja', 'Desai', 'HR', '2024-01-05', 29000.00),
('Vikas', 'Yadav', 'Sales', '2020-09-10', 45000.00),
('Anjali', 'Trivedi', 'Finance', '2023-03-15', 40000.00),
('Harsh', 'Dave', 'IT', '2024-07-01',15000.00);

SELECT * FROM Customers INNER JOIN Orders ON Customers.CustomerID = Orders.OrderID;

SELECT * FROM Customers LEFT JOIN Orders ON Customers.CustomerID = Orders.OrderID;

SELECT * from Customers RIGHT JOIN Orders ON  Customers.CustomerID = Orders.OrderID;

SELECT * from Customers RIGHT JOIN Orders ON  Customers.CustomerID = Orders.OrderID UNION
SELECT * FROM Customers LEFT JOIN Orders ON Customers.CustomerID = Orders.OrderID;

SELECT FirstName,LastName FROM Customers WHERE CustomerID IN (SELECT CustomerID FROM Orders WHERE TotalAmount > (SELECT AVG(TotalAmount) FROM Orders));


SELECT * FROM Employees AS e WHERE Salary > (SELECT AVG(Salary) FROM Employees AS ee WHERE e.Department = ee.Department);

SELECT YEAR(OrderDate) AS YEARS , MONTH(OrderDate) AS MONTHS FROM Orders;

SELECT DATEDIFF('2026-12-13',OrderDate) AS Different_In_Days FROM Orders;

SELECT DATE_FORMAT(OrderDate, '%d-%M-%Y') AS Format_datas FROM Orders;

SELECT CONCAT(FirstName,'',LastName) AS FULL_NAME FROM Customers;

SELECT REPLACE(FirstName,'Rahul', 'Meet' ) AS NAME_change FROM Customers;

SELECT UPPER(FirstName) AS Uppercase_FristName , lower(LastName) AS Lowercase_LastName FROM Customers;

SELECT TRIM(Email) FROM Customers;

SELECT SUM(TotalAmount) AS Sum_TotalAmount FROM Orders;

SELECT * ,RANK() OVER (ORDER BY TotalAmount) AS RANKING_TOTAL_AMOUNT FROM Orders;

SELECT TotalAmount ,
CASE  
WHEN TotalAmount >= 2000 THEN '20% DISCOUNT' 
WHEN TotalAmount >= 1000 THEN '10% DISCOUNT'
WHEN TotalAmount >= 500 THEN '5% DISCOUNT'
ELSE 'NO DISOUNT'
END AS DISCOUNT
FROM Orders;

SELECT Salary ,
CASE  
WHEN Salary >= 35000 THEN 'High' 
WHEN Salary >= 25000 THEN 'Medium'
ELSE 'Low'
END AS DISCOUNT
FROM Employees;

