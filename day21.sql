USE master;
GO

/* Create Database */
CREATE DATABASE [CustomerOrdersDB]
ON PRIMARY
(
    NAME = 'CustomerOrders_Data',
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\CustomerOrders_Data.mdf',
    SIZE = 10MB,
    FILEGROWTH = 64MB
)
LOG ON
(
    NAME = 'CustomerOrders_Log',
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\DATA\CustomerOrders_Log.ldf',
    SIZE = 10MB,
    FILEGROWTH = 64MB
);
GO

ALTER DATABASE [CustomerOrdersDB] SET RECOVERY SIMPLE;
ALTER DATABASE [CustomerOrdersDB] SET AUTO_CLOSE OFF;
ALTER DATABASE [CustomerOrdersDB] SET COMPATIBILITY_LEVEL = 170;
GO

USE [CustomerOrdersDB];
GO

/* Customers Table */
CREATE TABLE dbo.Customers
(
    CustomerId INT PRIMARY KEY,
    FullName   VARCHAR(100) NOT NULL,
    City       VARCHAR(50),
    Segment    VARCHAR(20),
    IsActive   BIT DEFAULT 1,
    CreatedOn DATE NOT NULL
);
GO

/* Orders Table */
CREATE TABLE dbo.Orders
(
    OrderId     INT PRIMARY KEY,
    CustomerId  INT NOT NULL,
    OrderDate   DATE NOT NULL,
    Amount      DECIMAL(10,2) CHECK (Amount > 0),
    Status      VARCHAR(20),
    PaymentMode VARCHAR(20),
    CONSTRAINT FK_Customer_Order 
        FOREIGN KEY (CustomerId) 
        REFERENCES dbo.Customers(CustomerId)
);
GO

/* Insert Customers */
INSERT INTO dbo.Customers
VALUES
(101,'Gopi Suresh','Coimbatore','Retail',1,'2025-11-12'),
(102,'Anita Ravi','Chennai','Corporate',1,'2025-10-05'),
(103,'Karthik Mohan','Bengaluru','Retail',1,'2025-09-15'),
(104,'Meena Kumar','Chennai','Retail',0,'2024-12-20'),
(105,'Suresh Babu','Hyderabad','Corporate',1,'2025-01-10');
GO

/* Insert Orders */
INSERT INTO dbo.Orders
VALUES
(5001,101,'2026-01-10',1200.00,'Delivered','UPI'),
(5002,101,'2026-01-15',850.00,'Pending','Card'),
(5003,102,'2026-01-05',5000.00,'Delivered','Card'),
(5004,103,'2025-12-30',300.00,'Cancelled','Cash'),
(5005,105,'2026-01-18',2500.00,'Delivered','UPI'),
(5006,102,'2026-01-20',1500.00,'Pending','UPI');
GO
