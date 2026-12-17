# SQL Practice Project --- Customers, Orders & Employees

**Author:** Sanjay Kushwaha\
**Database:** MySQL\
**Project Type:** SQL Fundamentals, Joins, Subqueries, Date & String
Functions, Window Functions, and Conditional Logic

------------------------------------------------------------------------

## 1. Project Overview

This project is a hands-on MySQL practice database built around three
related business datasets:

-   **Customers** --- stores customer identity, contact information, and
    registration dates.
-   **Orders** --- stores order dates and order amounts, with an
    optional reference to a customer.
-   **Employees** --- stores employee details, departments, hire dates,
    and salaries.

The project demonstrates how to create relational tables, insert sample
records, retrieve related data, and apply commonly used SQL functions
and analytical queries.

## 2. Project Objectives

-   Create tables using primary-key and foreign-key constraints.
-   Insert sample records into all three tables.
-   Practice `INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`, and a
    MySQL-compatible `FULL OUTER JOIN` alternative.
-   Use subqueries to compare values against averages.
-   Extract, calculate, and format date values.
-   Apply string functions such as `CONCAT`, `REPLACE`, `UPPER`,
    `LOWER`, and `TRIM`.
-   Use window functions for running totals and ranking.
-   Apply `CASE` expressions for discounts and salary categories.

## 3. Database Schema

### Entity Relationship Diagram

``` mermaid
erDiagram
    CUSTOMERS ||--o{ ORDERS : places
    CUSTOMERS {
        INT CustomerID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Email UK
        DATE RegistrationDate
    }
    ORDERS {
        INT OrderID PK
        INT CustomerID FK
        DATE OrderDate
        DECIMAL TotalAmount
    }
    EMPLOYEES {
        INT EmployeeID PK
        VARCHAR FirstName
        VARCHAR LastName
        VARCHAR Department
        DATE HireDate
        DECIMAL Salary
    }
```

**Relationship details**

-   `Customers.CustomerID` is the primary key of the Customers table.
-   `Orders.OrderID` is the primary key of the Orders table.
-   `Orders.CustomerID` is a foreign key referencing
    `Customers.CustomerID`.
-   One customer can have zero, one, or multiple orders.
-   An order can have a `NULL` CustomerID because the foreign-key column
    is nullable.
-   Employees is an independent table in this practice dataset; no
    relationship to Customers or Orders is defined.

## 4. Table Structure

  Table       Column             Data type       Constraint / purpose
  ----------- ------------------ --------------- -----------------------
  Customers   CustomerID         INT             Primary key
  Customers   FirstName          VARCHAR(50)     First name
  Customers   LastName           VARCHAR(50)     Last name
  Customers   Email              VARCHAR(100)    Unique, not null
  Customers   RegistrationDate   DATE            Registration date
  Orders      OrderID            INT             Primary key
  Orders      CustomerID         INT             Foreign key; nullable
  Orders      OrderDate          DATE            Order date
  Orders      TotalAmount        DECIMAL(10,2)   Order value
  Employees   EmployeeID         INT             Primary key
  Employees   FirstName          VARCHAR(50)     First name
  Employees   LastName           VARCHAR(50)     Last name
  Employees   Department         VARCHAR(50)     Department
  Employees   HireDate           DATE            Hiring date
  Employees   Salary             DECIMAL(10,2)   Salary

## 5. Project Workflow

``` mermaid
flowchart TD
    A([Start]) --> B[Create MySQL database]
    B --> C[Create Customers table]
    C --> D[Create Orders table]
    D --> E[Create Employees table]
    E --> F[Insert Customers records]
    F --> G[Insert Orders records]
    G --> H[Insert Employees records]
    H --> I[Run JOIN queries]
    I --> J[Run subqueries]
    J --> K[Apply date and string functions]
    K --> L[Run window functions]
    L --> M[Apply CASE expressions]
    M --> N[Review query results]
    N --> O([End])
```

## 6. SQL Topics and Queries Included

The SQL script contains 17 practice queries.

  ------------------------------------------------------------------------
                           No. SQL topic             Purpose
  ---------------------------- --------------------- ---------------------
                             1 INNER JOIN            Show customers with
                                                     matching orders

                             2 LEFT JOIN             Show every customer
                                                     and any matching
                                                     orders

                             3 RIGHT JOIN            Show every order and
                                                     any matching customer

                             4 FULL OUTER JOIN       Combine left- and
                               alternative           right-join results
                                                     using `UNION`

                             5 Subquery + AVG        Find customers with
                                                     an order above the
                                                     average order amount

                             6 Subquery + AVG        Find employees
                                                     earning above the
                                                     average salary

                             7 YEAR() and MONTH()    Extract year and
                                                     month from an order
                                                     date

                             8 DATEDIFF() and        Calculate days
                               CURDATE()             between an order date
                                                     and today

                             9 DATE_FORMAT()         Format dates as
                                                     `DD-MMM-YYYY`

                            10 CONCAT()              Combine employee
                                                     first and last names

                            11 REPLACE()             Replace a matching
                                                     name in a string

                            12 UPPER() and LOWER()   Change text letter
                                                     case

                            13 TRIM()                Remove leading and
                                                     trailing spaces

                            14 SUM() OVER()          Calculate a running
                                                     order total

                            15 RANK() OVER()         Rank orders by amount

                            16 CASE                  Calculate discount
                                                     percentage, discount
                                                     amount, and final
                                                     amount

                            17 CASE                  Classify employee
                                                     salaries as High,
                                                     Medium, or Low
  ------------------------------------------------------------------------

## 7. Data Summary

  Table         Number of sample records
  ----------- --------------------------
  Customers                           10
  Orders                              10
  Employees                           15
  **Total**                       **35**

### Important sample-data notes

-   Customer IDs `1` through `5` have matching orders.
-   Customer ID `7` also has a matching order.
-   Orders `106`, `108`, `109`, and `110` have `NULL` in `CustomerID`.
-   Customers `6`, `8`, `9`, and `10` have no matching order in the
    supplied sample data.
-   The Employees table contains 15 records across Sales, HR, IT,
    Finance, and Marketing.

## 8. MySQL FULL OUTER JOIN Alternative

MySQL does not provide a native `FULL OUTER JOIN` syntax. The project
simulates the result by combining a `LEFT JOIN` and a `RIGHT JOIN` with
`UNION`.

``` sql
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
```

`UNION` removes duplicate rows. Use `UNION ALL` only when duplicate rows
should be retained.

## 9. How to Run the Project

1.  Open MySQL Workbench or another MySQL client.
2.  Create or select a database.
3.  Run the `CREATE TABLE` statements in the provided SQL script.
4.  Insert records in this order: Customers, Orders, and Employees.
5.  Execute the practice queries individually.
6.  Review the results and experiment by changing filters, sort order,
    and aggregate functions.

**Note:** If you run the script more than once, the table names and
primary keys may already exist. Use a fresh database or carefully remove
the existing tables before rerunning the table-creation section.

## 10. Skills Demonstrated

-   Relational database design
-   Primary keys and foreign keys
-   Data insertion and retrieval
-   SQL joins and subqueries
-   Aggregate and date functions
-   String manipulation
-   Window functions
-   Conditional expressions
-   MySQL query writing and result interpretation

## 11. Author

**Sanjay Kushwaha**\
*SQL Practice Project --- MySQL*

------------------------------------------------------------------------

*This project is intended for learning and practicing SQL concepts using
sample customer, order, and employee data.*
