-- =====================================================================
-- Banco de dados de vendas: criação das tabelas e carga dos CSVs
-- MySQL 8.0
--
-- Antes de rodar: copie os 8 arquivos da pasta dados/ para a pasta que o
-- MySQL libera para importação. Para ver qual é:
--     SHOW VARIABLES LIKE 'secure_file_priv';
-- No Windows costuma ser C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/
-- Se a sua for outra, troque o caminho nos LOAD DATA abaixo.
--
-- Os CSVs usam ponto e vírgula (;) como separador, datas em dd/mm/aaaa,
-- e foram salvos no Windows (fim de linha \r\n).
-- =====================================================================

DROP DATABASE IF EXISTS vendas_sql_reports;
CREATE DATABASE vendas_sql_reports CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE vendas_sql_reports;

-- ---------------------------------------------------------------------
-- Tabelas de cadastro (sem chave estrangeira)
-- ---------------------------------------------------------------------
CREATE TABLE Categories (
    CategoryID   INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL,
    Description  VARCHAR(255)
);

CREATE TABLE Customers (
    CustomerID   INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    ContactName  VARCHAR(100),
    Address      VARCHAR(150),
    City         VARCHAR(60),
    PostalCode   VARCHAR(20),
    Country      VARCHAR(50)
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    LastName   VARCHAR(50) NOT NULL,
    FirstName  VARCHAR(50) NOT NULL,
    BirthDate  DATE,
    Photo      VARCHAR(100),
    Notes      TEXT
);

CREATE TABLE Shippers (
    ShipperID   INT PRIMARY KEY,
    ShipperName VARCHAR(60) NOT NULL,
    Phone       VARCHAR(30)
);

CREATE TABLE Suppliers (
    SupplierID   INT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    ContactName  VARCHAR(100),
    Address      VARCHAR(150),
    City         VARCHAR(60),
    PostalCode   VARCHAR(20),
    Country      VARCHAR(50),
    Phone        VARCHAR(30)
);

-- ---------------------------------------------------------------------
-- Tabelas com chave estrangeira (criadas depois das que elas usam)
-- ---------------------------------------------------------------------
CREATE TABLE Products (
    ProductID   INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    SupplierID  INT,
    CategoryID  INT,
    Unit        VARCHAR(50),
    Price       DECIMAL(10,2),
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID),
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE Orders (
    OrderID    INT PRIMARY KEY,
    CustomerID INT,
    EmployeeID INT,
    OrderDate  DATE,
    ShipperID  INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (ShipperID)  REFERENCES Shippers(ShipperID)
);

CREATE TABLE OrderDetails (
    OrderDetailID INT PRIMARY KEY,
    OrderID       INT NOT NULL,
    ProductID     INT NOT NULL,
    Quantity      INT NOT NULL,
    FOREIGN KEY (OrderID)   REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

-- ---------------------------------------------------------------------
-- Carga dos CSVs (na ordem das chaves estrangeiras)
-- ---------------------------------------------------------------------
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Categories.csv'
INTO TABLE Categories CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Customers.csv'
INTO TABLE Customers CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Employees.csv'
INTO TABLE Employees CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS
(EmployeeID, LastName, FirstName, @BirthDate, Photo, Notes)
SET BirthDate = STR_TO_DATE(@BirthDate, '%d/%m/%Y');

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Shippers.csv'
INTO TABLE Shippers CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Suppliers.csv'
INTO TABLE Suppliers CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Products.csv'
INTO TABLE Products CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Orders.csv'
INTO TABLE Orders CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS
(OrderID, CustomerID, EmployeeID, @OrderDate, ShipperID)
SET OrderDate = STR_TO_DATE(@OrderDate, '%d/%m/%Y');

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/OrderDetails.csv'
INTO TABLE OrderDetails CHARACTER SET utf8mb4
FIELDS TERMINATED BY ';' LINES TERMINATED BY '\r\n' IGNORE 1 ROWS;

-- ---------------------------------------------------------------------
-- Conferência: quantidade de linhas em cada tabela
-- Esperado: Categories 8, Customers 91, Employees 9, Shippers 3,
--           Suppliers 29, Products 77, Orders 830, OrderDetails 2155
-- ---------------------------------------------------------------------
SELECT 'Categories' AS tabela, COUNT(*) AS linhas FROM Categories
UNION ALL SELECT 'Customers',    COUNT(*) FROM Customers
UNION ALL SELECT 'Employees',    COUNT(*) FROM Employees
UNION ALL SELECT 'Shippers',     COUNT(*) FROM Shippers
UNION ALL SELECT 'Suppliers',    COUNT(*) FROM Suppliers
UNION ALL SELECT 'Products',     COUNT(*) FROM Products
UNION ALL SELECT 'Orders',       COUNT(*) FROM Orders
UNION ALL SELECT 'OrderDetails', COUNT(*) FROM OrderDetails;
