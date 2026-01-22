SELECT * FROM Customers;
SELECT * FROM Orders




--SUB QUERY IN SQL

SELECT * FROM Customers 
WHERE Customer_ID
IN(SELECT DISTINCT Customer_ID FROM Orders WHERE order_date BETWEEN '2024-08-01' AND '2024-08-31')


SELECT * FROM Customers
WHERE Customer_ID 
IN (SELECT DISTINCT Customer_ID FROM Orders WHERE Order_Date NOT BETWEEN  '2024-08-01' AND '2024-08-31')

--Fetch the data from employees table where salary is greater than average salary


SELECT * FROM Employees

SELECT * FROM Employees
WHERE Salary > (SELECT AVG(Salary) FROM Employees)