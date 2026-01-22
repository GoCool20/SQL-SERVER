


--==============GROUP BY ASSIGNMENT:=================== 
--Q1. Find total salary of each department
SELECT * FROM EMPLOYEE
SELECT DEPT, SUM(SALARY) [TOTAL SALARY]
FROM EMPLOYEE
GROUP BY DEPT

--Q2. Find number of employees in each department
SELECT DEPT, COUNT(NAME) [NO.EMPLOYEE]
FROM EMPLOYEE
GROUP BY DEPT

--Q3. Find average salary per department
SELECT DEPT, AVG(SALARY) [AVG SALARY]
FROM EMPLOYEE
GROUP BY DEPT

--==============HAVING ASSIGNMENT===================
--Q4. Show departments where total salary is more than 20000
SELECT DEPT, SUM(SALARY)
FROM EMPLOYEE
GROUP BY DEPT
HAVING SUM(SALARY)>=20000


--Q5. Show departments having more than 3 employees
SELECT DEPT, COUNT(NAME)
FROM EMPLOYEE
GROUP BY DEPT
HAVING COUNT(NAME)>3

--Q6. Show departments where average salary is above 6000
SELECT DEPT, AVG(SALARY)
FROM EMPLOYEE
GROUP BY DEPT
HAVING AVG(SALARY)>6000
