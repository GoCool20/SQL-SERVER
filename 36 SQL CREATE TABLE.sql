
CREATE DATABASE STUDENT

USE STUDENT

CREATE TABLE Student_Marathon(
	Student_Name nvarchar(256),
	Gender char(1),
	Age tinyint,
	Event_Date Date,
	Distance Decimal(5,2)
)

SELECT * FROM Student_Marathon

--DROP TABLE Student_Marathon


INSERT INTO Student_Marathon(Student_Name,Gender,Age,Event_Date,Distance)
VALUES
('GOKUL SHINDE','M',22,'2025-12-12',5.12); -- DATE FORMAT YYYY-MM-DD


INSERT INTO Student_Marathon(Student_Name,Gender,Age,Event_Date,Distance)
VALUES
('KRUSHNA SHINDE','M',21,'2025-11-30',5.89); -- DATE FORMAT YYYY-MM-DD

