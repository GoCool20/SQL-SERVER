--SQL INSERT INTO STATEMENT
SELECT * FROM DBO.Employees

-- METHOD 1
INSERT INTO Employees(EmployeeID,FirstName,LastName,Department,Salary,HireDate)
VALUES
(6,'Sharada','Shinde','IT','100000','2018-04-11')

-- METHOD 2
INSERT INTO Employees(EmployeeID,FirstName,LastName)
VALUES(8,'Rohit','Mehra')

-- METHOD 3
INSERT INTO Employees
VALUES(7,'Vijay','Patil','IT','50000','2018-04-11')

SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE table_name = 'Employees'

SELECT * FROM INFORMATION_SCHEMA.TABLES


/*
Catalog (Database)
   ├── Schemas (dbo, sales, hr, etc.)
   │       └── Tables, Views, Procedures, Functions
*/