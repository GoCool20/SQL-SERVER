--NULL OPERATOR
SELECT * FROM DBO.Employees

-- NULL OPERATOR

INSERT INTO Employees(EmployeeID,FirstName,LastName,Department,Salary,HireDate)
VALUES(9,'Krushna','Shinde','','900000','2019-09-09')


INSERT INTO Employees(EmployeeID,FirstName,LastName,Department,Salary,HireDate)
VALUES(10,'Rajendra','Shinde','0','900000','2019-09-09')

--FOLLOWING WILL NOT WORK
SELECT * FROM DBO.EmployeeRecords
WHERE Department = NULL

--BUT THIS WILL WORK
SELECT * FROM DBO.Employees
WHERE Department IS NULL

--IS NOT NULL
SELECT * FROM DBO.Employees
WHERE Department IS NOT NULL
