--SELECT DISTINCT IN SQL - 2

USE Employee_Details

CREATE TABLE EmployeeRecords(
	EmployeeID INT PRIMARY KEY,
	FirstName NVARCHAR(50),
	LastName NVARCHAR(50),
	Department NVARCHAR(50),
	Salary DECIMAL (10,2)
);

INSERT INTO EmployeeRecords (EmployeeID, FirstName, LastName, Department, Salary)
VALUES
(1,'John','Miller','HR',60000),
(2,'Jane','Smith','Finance',75000),
(3,'John','Miller','HR',60000),
(4,'Emily','Davis','IT',850000),
(5,'Michael','Brown','Finance',75000),
(6,'Jane','Smith','Finance',75000);



SELECT * FROM EmployeeRecords;

SELECT DISTINCT FirstName FROM EmployeeRecords; 

SELECT DISTINCT LastName, FirstName FROM EmployeeRecords;

SELECT DISTINCT Salary FROM EmployeeRecords;

SELECT DISTINCT * FROM EmployeeRecords;