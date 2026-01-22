--NOT EQUAL
SELECT * FROM DBO.EmployeeRecords
WHERE FirstName != 'John';

--NOT OPERATOR 
SELECT * FROM DBO.EmployeeRecords
WHERE NOT FirstName = 'John' AND NOT Salary = 60000;

SELECT * FROM DBO.EmployeeRecords
WHERE NOT LastName = 'Miller' OR NOT Department = 'HR';

--BETWEEN OPERATOR
SELECT * FROM DBO.EmployeeRecords
WHERE Salary BETWEEN 75000 AND 85000

-- IN OPERATOR 
SELECT * FROM DBO.EmployeeRecords
WHERE Department IN('HR')

SELECT * FROM DBO.EmployeeRecords
WHERE Department IN('Finance')

SELECT * FROM DBO.EmployeeRecords
WHERE Department IN('HR','Finance') OR Department = 'IT'


