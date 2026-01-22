/*
🔹 WHERE Clause
1.	Write a query to fetch all employees whose salary is greater than 40,000.
SELECT * FROM EMPLOYEES WHERE SALARY > 40000

2.	Retrieve all customers who belong to the city 'Delhi'.
SELECT * FROM CUSTOMERS WHERE CITY = 'Delhi'

3.	Get all products whose price is between 100 and 500.
SELECT * FROM PRODUCTS WHERE PRICE BETWEEN 100 AND 500

4.	Fetch all employees who joined after January 1, 2022.
SELECT * FROM EMPLOYEES WHERE DOJ > '2022-01-01'

5.	Display all students whose name starts with the letter 'A'.
SELECT * STUDENTS WHERE NAME LIKE 'A%'

6.	Retrieve all employees except those working in the ‘HR’ department.
SELECT * FROM EMPLOYEES WHERE DEPARTMENT NOT IN(HR)

7.	Get all orders placed on ‘2023-12-25’.
SELECT * FROM ORDERS WHERE ORDER_DATE = ‘2023-12-25'

8.	Retrieve all customers whose phone number is not null.
SELECT * FROM CUSTOMERS WHERE PHONE_NO IS NOT NULL

9.	Get all employees who are either in 'IT' or 'Finance' department.
SELECT * FROM EMPLOYEES WHREE DEPT IN('IT','FINANCE')
SELECT * FROM EMPLOYEES WHERE DEPT = 'IT' OR DEPT = 'FINANCE'

10.	Fetch all records where employee salary is not equal to 30,000.
SELECT * FROM EMPLOYEES WHERE SALARY <> 30,000
________________________________________
🔹 GROUP BY Clause
11.	Write a query to display department-wise total salary of employees.
SELECT DEPT, SUM(SALARY) AS [TOTAL SALARY]
FROM EMPLOYEES
GROUP BY DEPT
ORDER BY [TOTAL SALARY]

12.	Display the number of employees in each department.
SELECT DEPT, COUNT(EMP_ID) AS [TOTAL EMPLOYEES]
FROM EMPLOYEE
GROUP BY DEPT


13.	Retrieve total sales made by each salesperson.
SELECT ID, SUM(SALES) AS [SALES]
FROM SALES_TABLE
GROUP BY ID


14.	Find the average salary for each job title.
SELECT JOB_TITLE, AVG(SALARY)
FROM SALARY
GROUP BY JOB_TITLE


15.	Display total order amount for each customer.
SELECT CUSTOMERID, SUM(AMOUNT)
FROM CUSTOMERS
GROUP BY CUSTOMERID

16.	Get department names having more than 3 employees.
SELECT DEPT, COUNT(EMP_ID) AS [NO. OF EMP]
FROM EMPLOYEES
GROUP BY DEPT
HAVING COUNT(EMP_ID) >= 3


17.	Find maximum salary in each department.
SELECT DEPT, MAX(SALARY) AS MAX_SALARY
FROM DEPARTMENT
GROUP BY DEPT


18.	Count the number of products available in each category.
SELECT CATEGORY, COUNT(PRODUCT)
FROM PRODUCTS
GROUP BY CATEGORY


19.	Retrieve the total quantity of items sold by each store.
SELECT STORE_NAME, SUM(ITEM_SOLD) SOLDiTEM
FROM STORES
GROUP BY STORE_NAME


20.	Get average marks for each subject from the student table.
SELECT SUBJECT, AVG(MARKS) AVGmARKS
FROM STUDENTS 
GROUP BY SUBJECT
ORDER BY SUBJECT

________________________________________
🔹 HAVING Clause
21.	Display departments having total salary greater than 1,00,000.
SELECT DEPT, SUM(SALARY)
FROM DEPARTMENTS
GROUP BY DEPT
HAVING SUM(SALARY) > 100000

22.	Find job titles having an average salary above 50,000.
SELECT JOBTITLE, AVG(SALARY)
FROM DEPARTMENT
GROUP BY JOBTITLE
HAVING > 50000

23.	Retrieve customers who placed more than 5 orders.
SELECT C_ID, COUNT(ORDER)
FROM ORDERS
GROUP BY C_ID
HAVING COUNT(ORDER)>5


24.	Show products having total sales quantity greater than 100.
SELECT PRODUCT, SUM(SALE_QUANTITY) 
FROM SALES
GROUP BY PRODUCT
HAVING SUM(SALE_QUANTITY)



25.	Display branches having more than 10 employees.
SELECT BRANCH, COUNT(EMP_ID)
FROM BRANCHES
GROUP BY BRANCH
HAVING COUNT(EMP_ID)>10


________________________________________

🔹 Operators (Arithmetic, Comparison, Logical)
26.	Write a query to increase salary by 10% for all employees.
UPDATE SALARY
SET SALARY = SALARY + (SALARY * 0.10)

27.	Retrieve employees whose salary is greater than or equal to 50,000.
SELECT * FROM EMPLOYEES WHERE SALARY >= 50000


28.	Display employees whose bonus is less than 5000 or greater than 20000.
SELECT * FROM EMPLOYEES WHERE BONUS < 5000 OR BONUS > 20000

29.	Fetch all records where employee name is not 'John'.
SELECT * FROM EMPLOYEES WHERE NAME <> 'John'

30.	Retrieve students who scored between 70 and 90 marks.
SELECT * FROM STUDENTS WHERE SCORE BETWEEN 70 AND 90

31.	Display products where price * quantity > 10000.
SELECT * FROM PRODUCTS WHERE (PRICE * QUANTITY) > 10000

32.	Retrieve employees working in ‘IT’ department and salary > 60,000.
SELECT * FROM EMPLOYEES WHERE DEPT = 'IT' AND SALARY > 60000


33.	Get all customers who belong to either 'Mumbai' or 'Pune'.
SELECT * FROM EMPLOYEE WHERE CITY = 'Mumbai' OR CITY = 'Pune'

34.	Fetch all employees who are not in ‘Sales’ department and joined before 2023.
SELECT * FROM EMPLOYEE WHERE DEPT <> 'SALES' AND DOJ < '2023-02-02'

35.	Retrieve all orders whose status is either ‘Delivered’ or ‘Shipped’.
SELECT * FROM ORDERS WHERE STATUS IN('DELIVERED','SHIPPED')

________________________________________
🔹 Set Operators (UNION, INTERSECT, EXCEPT)

36.	Combine employee names from two tables: Employee_2023 and Employee_2024.
SELECT EMPNAME FROM EMPLOYEE_2023 UNION SELECT EMPNAME FROM EMPLOYEE_2024

37.	Retrieve customer IDs that exist in both OnlineOrders and StoreOrders.
SELECT * FROM ONLLINEORDERS INTERSECT SELECT * FROM STOREORDERS

38.	Get product IDs that are available in WarehouseA but not in WarehouseB.
SELECT ID FROM WAREHOUSEA EXCEPT SELECT ID FROM WAREHOUSEB

39.	Display all unique city names from CustomerIndia and CustomerUSA.
SELECT CITY FROM CUSTOMERINDIA UNION SELECT * FROM CUSTOMERUSA

40.	Find all employee IDs present in OldEmployees but not in CurrentEmployees.
SELECT ID FROM EMPLOYEE EXCEPT SELECT * FROM CURRENTEMPLOYEES

________________________________________
🔹 Joins (INNER, LEFT, RIGHT, FULL)
41.	Write a query to display employee names with their department names.
SELECT EMP_NAME 
FROM EMPLOYEES 
INNER JOIN
DEPARTMENT
ON EMPLOYEES.DEPT_ID = DEOARTMENT.DEPT_ID


42.	Retrieve all employees and their manager names using self join.



43.	Display all customers with their corresponding order details.
SELECT *
FROM CUSTOMERS 
INNER JOIN 
ORDERS 
ON CUSTOMERS.C_ID = ORDER.C_ID


44.	Get all departments even if no employees are assigned.
SELECT * 
FROM
DEPARTMENT  LEFT JOIN 
EMPLOYEES
ON DEPARTMENT.DEPT_ID = EMPLOYEES.DEPT_ID


45.	Show all employees and their project names; include employees not assigned to any project.
SELECT * 
FROM EMPLOYEES 
LEFT JOIN
PROJECTS
ON EMPLOYEE.PJID = PROJECT.PJID




46.	Display all customers even if they have not placed any orders.
SELECT * 
FROM CUSTOMERS
LEFT JOIN
ORDERS
ON CUSTOMERS.C_ID = ORDERS.C_ID


47.	Retrieve all projects and employees, including those without any relation.
SELECT * 
FROM PROJECTS 
FULL JOIN 
EMPLOYEES
ON
PROJECT.PRJID = EMPLOYEES.PRJID


48.	Display student details along with course name using INNER JOIN.
SELECT *,COURSE.Cid
FROM STUDENT 
INNER JOIN
COURSE
ON STUDENT.Cid = COURSE.Cid



________________________________________
🔹 Constraints
49.	Create a table Employee with EmpID as PRIMARY KEY and Email as UNIQUE.
CREATE TABLE EMPLOYEE
(EmpID INT PRIMARYKEY(),
 Email UNIQUE
 
 );


50.	Write a query to add a CHECK constraint ensuring salary is greater than 10,000.


*/