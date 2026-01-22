

--1) How do you select all columns from the Employees table?
SELECT * FROM Employees


--2) How do you select only the FirstName and Last Name columns from the Employees table?
SELECT FirstName,LastName FROM Employees


--3) How do you find all employees who work in the 'IT' department?
SELECT * FROM Employees WHERE Department = 'IT'

--or

SELECT * FROM Employees WHERE Department LIKE 'IT'


--4) How do you select employees with a salary greater than 70,000?
SELECT * FROM Employees WHERE Salary > 70000

--5) How do you sort the results by Last Name in ascending order?
SELECT * FROM Employees ORDER BY LastName ASC
--or
SELECT * FROM Employees ORDER BY LastName 

--6) How do you select distinct departments from the Employees table?
SELECT DISTINCT Department FROM Employees


--7) How do you count the number of employees in each department?
SELECT Department, COUNT(EmployeeID) [No.of Employees]
FROM Employees
GROUP BY Department
--OR
SELECT Department, COUNT(*) 
FROM Employees
GROUP BY(Department)


--8) How do you find the maximum salary in the Employees table?
SELECT MAX(Salary) AS MAXSALARY FROM Employees

--9) How do you find the average salary of employees in the 'Finance' department?
--select avg(Salary) [Finance Average] from Employees where Department like 'Finance'

SELECT Department, AVG(Salary) AS AVGSALARY
FROM Employees
GROUP BY Department

--10) How do you select employees whose last name starts with 'M'?
SELECT * FROM Employees
WHERE LastName LIKE 'M%'


