/* =========================================================
   DATABASE CONTEXT
   ========================================================= */
USE [Customer-Orders];
GO

/* =========================================================
   TABLE CREATION
   ========================================================= */

/* Customer master table */
CREATE TABLE dbo.Customers
(
    CustomerId   INT         NOT NULL,
    FullName     VARCHAR(100),
    City         VARCHAR(50),
    Segment      VARCHAR(20),
    IsActive     BIT,
    CreatedOn    DATE,
    CONSTRAINT PK_Customers PRIMARY KEY (CustomerId)
);
GO

/* Orders transaction table */
CREATE TABLE dbo.Orders
(
    OrderId      INT         NOT NULL,
    CustomerId   INT         NOT NULL,
    OrderDate    DATE        NOT NULL,
    Amount       DECIMAL(10,2),
    Status       VARCHAR(20),
    PaymentMode  VARCHAR(20),
    CONSTRAINT PK_Orders PRIMARY KEY (OrderId),
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerId)
        REFERENCES dbo.Customers(CustomerId)
);
GO

/* =========================================================
   INSERT SAMPLE DATA
   ========================================================= */

/* Insert customer records */
INSERT INTO dbo.Customers
SELECT 101, 'Gopi Suresh',   'Coimbatore', 'Retail',    1, '2025-11-12' UNION ALL
SELECT 102, 'Anita Ravi',    'Chennai',    'Corporate', 1, '2025-10-05' UNION ALL
SELECT 103, 'Karthik Mohan', 'Bengaluru',  'Retail',    1, '2025-09-15' UNION ALL
SELECT 104, 'Meena Kumar',   'Chennai',    'Retail',    0, '2024-12-20' UNION ALL
SELECT 105, 'Suresh Babu',   'Hyderabad',  'Corporate', 1, '2025-01-10';
GO

/* Insert order records */
INSERT INTO dbo.Orders
SELECT 5001, 101, '2026-01-10', 1200.00, 'Delivered', 'UPI'  UNION ALL
SELECT 5002, 101, '2026-01-15',  850.00, 'Pending',   'Card' UNION ALL
SELECT 5003, 102, '2026-01-05', 5000.00, 'Delivered', 'Card' UNION ALL
SELECT 5004, 103, '2025-12-30',  300.00, 'Cancelled', 'Cash' UNION ALL
SELECT 5005, 105, '2026-01-18', 2500.00, 'Delivered', 'UPI'  UNION ALL
SELECT 5006, 102, '2026-01-20', 1500.00, 'Pending',   'UPI';
GO

/* =========================================================
   BASIC SELECT STATEMENTS
   ========================================================= */

/* View all customers */
SELECT *
FROM dbo.Customers;

/* View all orders */
SELECT *
FROM dbo.Orders;

/* Select only required columns */
SELECT CustomerId,
       FullName,
       City
FROM dbo.Customers;

/* List unique cities */
SELECT DISTINCT City
FROM dbo.Customers;

/* Rename columns using aliases */
SELECT FullName AS Name,
       City     AS Location
FROM dbo.Customers;

/* =========================================================
   FILTERING WITH WHERE
   ========================================================= */

/* Customers from Chennai */
SELECT *
FROM dbo.Customers
WHERE City = 'Chennai';

/* Delivered orders paid via UPI */
SELECT *
FROM dbo.Orders
WHERE Status = 'Delivered'
  AND PaymentMode = 'UPI';

/* Non-delivered orders paid via UPI */
SELECT *
FROM dbo.Orders
WHERE Status != 'Delivered'
  AND PaymentMode = 'UPI';

/* Customers from selected cities */
SELECT *
FROM dbo.Customers
WHERE City IN ('Chennai', 'Coimbatore');

/* Orders within amount range */
SELECT *
FROM dbo.Orders
WHERE Amount >= 800
  AND Amount <= 3000;

/* Names starting with letter S */
SELECT *
FROM dbo.Customers
WHERE FullName LIKE 'S%';

/* Names starting with S and ending with u */
SELECT *
FROM dbo.Customers
WHERE FullName LIKE 'S%u';

/* =========================================================
   ADVANCED QUERY – SECOND HIGHEST ORDER AMOUNT
   ========================================================= */

/*
   Step 1: Get top 2 highest orders
   Step 2: From those, fetch the smaller one (2nd highest)
*/
SELECT *
FROM (
        SELECT TOP (2) *
        FROM dbo.Orders
        ORDER BY Amount DESC
     ) AS RankedOrders
ORDER BY Amount ASC;
