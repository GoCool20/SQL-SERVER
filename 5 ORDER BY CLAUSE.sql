--ORDER BY CLAUSE

SELECT * FROM [dbo].[EmployeeRecords]
ORDER BY Salary;

SELECT * FROM [dbo].[EmployeeRecords]
ORDER BY Salary DESC;

/* Here the FirstName is sorted in Ascending order and if 
there are two same name then they are sorted using descending order of salary
*/
SELECT * FROM [dbo].[EmployeeRecords]
ORDER BY FirstName ASC, Salary DESC;

