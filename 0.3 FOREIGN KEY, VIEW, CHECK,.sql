/*
Write a query to create a table Orders with a foreign key referencing Customers(CustomerID).
Write a SQL query to create a view of Employees showing EmpID, Name, Salary.
Write a query to drop the view Employee_View.
Write a query to create a table Attendance with a CHECK constraint that HoursWorked > 0.
Write a query to create a table that stores Date of Joining with a proper DATE datatype.
*/

--Write a query to create a table Orders with a foreign key referencing Customers(CustomerID).
--CUSTOMER
--ORDERS


--CREATING TABLE

CREATE TABLE Students(ID INT PRIMARY KEY, NAME VARCHAR(30),LASTNAME VARCHAR(30), AGE INT)

--INSERTING RECORDS
INSERT INTO Students
VALUES
(001,'RADHIKA','SHINDE',26),
(002,'GOKUL','SHINDE',23),
(003,'SHARADA','SHINDE',25)

INSERT INTO Students
VALUES
(4,'KRUSHNA','SHINDE',22)

SELECT * FROM Students


CREATE TABLE LIBRARY(ID INT FOREIGN KEY(ID) REFERENCES Students(ID), BOOK_NAME VARCHAR(50))

INSERT INTO LIBRARY
VALUES 
(4,'ATOMIC HABIT')



SELECT * FROM Students

SELECT * FROM STUDENT_RECORD

CREATE VIEW STUDENT_RECORD 
AS
SELECT ID,NAME 
FROM Students


INSERT INTO STUDENT_RECORD
VALUES
(5,'BHAIYA')

--DROP -> STRUCTURE DELETE WITH DATA
--TRUNCATE -> ONLY DATA DELETES STRUCTURE REMAIN AS IT IS

DROP TABLE STUDENTS


