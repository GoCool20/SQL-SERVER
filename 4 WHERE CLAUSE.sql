
SELECT * FROM [dbo].[EmployeeRecords]
WHERE EmployeeID = 2;

SELECT EmployeeID,FirstName FROM [dbo].[EmployeeRecords]
WHERE EmployeeID = 2;

SELECT * FROM DBO.EmployeeRecords
WHERE Salary >= 75000;

SELECT DISTINCT * FROM DBO.EmployeeRecords
WHERE Salary < 75000;

SELECT DISTINCT FirstName, LastName, Salary FROM DBO.EmployeeRecords
WHERE Salary < 75000;

