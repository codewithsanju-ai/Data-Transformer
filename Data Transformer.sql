-- =====================================================
-- SQL PRACTICE: Customers, Orders, Employees (MySQL)
-- =====================================================

-- ---------- TABLE CREATION ----------
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE NOT NULL,
    RegistrationDate DATE
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    HireDate DATE,
    Salary DECIMAL(10,2)
);

-- ---------- DATA INSERTION ----------
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, RegistrationDate)
VALUES
(1, 'John', 'Doe', 'john@gmail.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane@gmail.com', '2021-11-02'),
(3, 'Rahul', 'Sharma', 'rahul@gmail.com', '2022-05-10'),
(4, 'Priya', 'Patel', 'priya@gmail.com', '2022-06-20'),
(5, 'Amit', 'Verma', 'amit@gmail.com', '2022-07-12'),
(6, 'Neha', 'Joshi', 'neha@gmail.com', '2022-08-05'),
(7, 'Rohan', 'Mehta', 'rohan@gmail.com', '2022-09-18'),
(8, 'Sneha', 'Shah', 'sneha@gmail.com', '2022-10-25'),
(9, 'Vikas', 'Yadav', 'vikas@gmail.com', '2022-11-14'),
(10, 'Anjali', 'Gupta', 'anjali@gmail.com', '2022-12-01');

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, TotalAmount)
VALUES
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75),
(103, 3, '2023-07-05', 350.00),
(104, 4, '2023-07-08', 450.25),
(105, 5, '2023-07-10', 120.00),
(106, NULL, '2023-07-12', 550.50),
(107, 7, '2023-07-15', 275.75),
(108, NULL, '2023-07-18', 180.00),
(109, NULL, '2023-07-20', 620.50),
(110, NULL, '2023-07-22', 310.25);

INSERT INTO Employees
(EmployeeID, FirstName, LastName, Department, HireDate, Salary)
VALUES
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00),
(3, 'Rahul', 'Sharma', 'IT', '2019-06-10', 65000.00),
(4, 'Priya', 'Patel', 'Finance', '2022-02-15', 60000.00),
(5, 'Amit', 'Verma', 'Sales', '2020-08-25', 48000.00),
(6, 'Neha', 'Joshi', 'Marketing', '2021-07-12', 52000.00),
(7, 'Rohan', 'Mehta', 'IT', '2018-11-05', 75000.00),
(8, 'Sneha', 'Shah', 'HR', '2022-09-18', 45000.00),
(9, 'Vikas', 'Yadav', 'Finance', '2019-04-22', 68000.00),
(10, 'Anjali', 'Gupta', 'Marketing', '2023-01-10', 47000.00),
(11, 'Karan', 'Malhotra', 'IT', '2020-05-14', 80000.00),
(12, 'Pooja', 'Desai', 'Sales', '2021-12-01', 53000.00),
(13, 'Arjun', 'Singh', 'Finance', '2017-08-19', 85000.00),
(14, 'Kavita', 'Rao', 'HR', '2023-04-05', 42000.00),
(15, 'Suresh', 'Kumar', 'Marketing', '2019-10-30', 62000.00);


-- =====================================================
-- QUERIES TO PERFORM
-- =====================================================

-- 1. INNER JOIN: Retrieve all orders and customer details where orders exist.
SELECT
    c.CustomerID,
    c.FirstName,
    c.LastName,
    c.Email,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers AS c
INNER JOIN Orders AS o
    ON c.CustomerID = o.CustomerID;


-- 2. LEFT JOIN: Retrieve all customers and their corresponding orders (if any).
SELECT
    c.CustomerID,
    c.FirstName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID;


-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers (if any).
SELECT
    c.CustomerID,
    c.FirstName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers AS c
RIGHT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID;


-- 4. FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching.
--    (MySQL me FULL OUTER JOIN nahi hota, isliye LEFT JOIN + UNION + RIGHT JOIN)
SELECT
    c.CustomerID,
    c.FirstName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers AS c
LEFT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID

UNION

SELECT
    c.CustomerID,
    c.FirstName,
    o.OrderID,
    o.OrderDate,
    o.TotalAmount
FROM Customers AS c
RIGHT JOIN Orders AS o
    ON c.CustomerID = o.CustomerID;


-- 5. Subquery to find customers who have placed orders worth more than the average amount.
SELECT DISTINCT
    c.CustomerID,
    c.FirstName,
    c.LastName
FROM Customers AS c
INNER JOIN Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE o.TotalAmount > (SELECT AVG(TotalAmount) FROM Orders);


-- 6. Subquery to find employees with salaries above the average salary.
SELECT
    EmployeeID,
    FirstName,
    Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees);


-- 7. Extract the year and month from the OrderDate.
SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate)  AS order_year,
    MONTH(OrderDate) AS order_month
FROM Orders;


-- 8. Calculate the difference in days between two dates (order date and current date).
SELECT
    OrderID,
    OrderDate,
    DATEDIFF(CURDATE(), OrderDate) AS days_difference
FROM Orders;


-- 9. Format the OrderDate to a more readable format (e.g., 'DD-MMM-YYYY').
SELECT
    OrderID,
    OrderDate,
    DATE_FORMAT(OrderDate, '%d-%b-%Y') AS formatted_date
FROM Orders;


-- 10. Concatenate FirstName and LastName to form a full name.
SELECT
    FirstName,
    LastName,
    CONCAT(FirstName, ' ', LastName) AS full_name
FROM Employees;


-- 11. Replace part of a string (e.g., replace 'John' with 'Jonathan').
SELECT
    FirstName,
    REPLACE(FirstName, 'John', 'Jonathan') AS replaced_name
FROM Customers;


-- 12. Convert FirstName to uppercase and LastName to lowercase.
SELECT
    FirstName,
    UPPER(FirstName) AS upper_case,
    LastName,
    LOWER(LastName)  AS lower_case
FROM Employees;


-- 13. Trim extra spaces from the Email field.
SELECT
    Email,
    TRIM(Email) AS trimmed_email
FROM Customers;


-- 14. Calculate the running total of TotalAmount for each order.
SELECT
    *,
    SUM(TotalAmount) OVER (ORDER BY OrderID) AS running_total
FROM Orders;


-- 15. Rank orders based on TotalAmount using the RANK() function.
SELECT
    *,
    RANK() OVER (ORDER BY TotalAmount DESC) AS rank_position
FROM Orders;


-- 16. Assign a discount based on TotalAmount in orders (> 1000: 10% off, > 500: 5% off).
SELECT
    OrderID,
    CustomerID,
    OrderDate,
    TotalAmount,
    CASE
        WHEN TotalAmount > 250 THEN 10
        WHEN TotalAmount > 100  THEN 5
        ELSE 0
    END AS DiscountPercent,
    CASE
        WHEN TotalAmount > 250 THEN TotalAmount * 0.10
        WHEN TotalAmount > 100  THEN TotalAmount * 0.05
        ELSE 0
    END AS DiscountAmount,
    CASE
        WHEN TotalAmount > 250 THEN TotalAmount * 0.90
        WHEN TotalAmount > 100  THEN TotalAmount * 0.95
        ELSE TotalAmount
    END AS FinalAmount
FROM Orders;


-- 17. Categorize employees' salaries as high, medium, or low.
SELECT
    EmployeeID,
    FirstName,
    LastName,
    Department,
    Salary,
    CASE
        WHEN Salary >= 65000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;