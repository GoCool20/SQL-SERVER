use ASSIGNMENTS
select * from EmployeeSales
--Questions for this assignment
--Write a query to calculate the total sales amount for each department in the EmployeeSales table.
SELECT Department, SUM(SaleAmount) [Total Sales]
FROM EmployeeSales
GROUP BY Department 

--Write a query to count the number of sales made by each employee.
SELECT EmployeeID, SUM(SaleAmount) [TotalSale]
FROM EmployeeSales
GROUP BY EmployeeID

--Write a query to calculate the average sale amount for each department.
SELECT Department, AVG(SaleAmount) [AVG Sale]
FROM EmployeeSales
GROUP BY Department

--Write a query to find the total sales amount for each employee, but only include employees who have made more than one sale.
SELECT 
    EmployeeID,
    SUM(SaleAmount) AS TotalSales
FROM EmployeeSales
GROUP BY EmployeeID
HAVING COUNT(SaleID) > 1;


--Write a query to find the total sales for each month in 2023.
SELECT
    DATENAME(MONTH, SaleDate) AS MonthName,
    SUM(SaleAmount) AS TotalSales
FROM EmployeeSales
WHERE YEAR(SaleDate) = 2023
GROUP BY DATENAME(MONTH, SaleDate), MONTH(SaleDate)
ORDER BY MONTH(SaleDate);
