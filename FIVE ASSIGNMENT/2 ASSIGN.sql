--Write a SQL query to find the names of employees who have a salary higher than the average salary of all employees.
SELECT FirstName, LastName, Salary
FROM Employees
WHERE Salary > (SELECT AVG(Salary)FROM Employees)

--Write a SQL query to list the employee names and their departments for employees who were hired after the oldest employee in the company.
SELECT * FROM Employees
WHERE HireDate > (SELECT MIN(HireDate) FROM Employees)


--Write a SQL query to find the details of the employee(s) with the highest salary.
SELECT * FROM Employees 
WHERE Salary = (SELECT MAX(Salary) FROM Employees)

--Write a SQL query to find the names of employees who work in the same department as 'John Smith'.
SELECT * FROM Employees
WHERE DepartmentID = (SELECT DepartmentID FROM EMPLOYEES WHERE FirstName = 'John')

--Write a SQL query to find the names of employees who do not belong to the department with the highest average salary.

SELECT FirstName, LastName
FROM Employees
WHERE DepartmentID NOT IN (
    SELECT DepartmentID
    FROM Employees
    GROUP BY DepartmentID
    HAVING AVG(Salary) = (
        SELECT MAX(AvgSalary)
        FROM (
            SELECT AVG(Salary) AS AvgSalary
            FROM Employees
            GROUP BY DepartmentID
        ) AS DeptAvg
    )
);



