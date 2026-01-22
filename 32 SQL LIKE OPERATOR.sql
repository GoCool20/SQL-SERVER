/*
SQL LIKE OPERATOR
	WILDCARDS - % AND _
	% -  MATCHES ANY NUMBER OF CHARACTERS (0 OR MORE)
	_ - MATCHES EXACTLY ONE CHARACTER

	THE LIKE OPERATOR IS USED IN SQL TO SEARCH FOR PATTERNS IN TEXT VALUES.
	IT IS MAINLY USED WITH THE WHERE CLAUSE
	
	FOR EX.
		1)WHERE Name LIKE 'G%';

		2)WHERE Name LIKE 'Ra%';
		
		3)WHERE City LIKE '%pur';
	
		4)WHERE Email LIKE '%gmail%';

		5)WHERE Code LIKE 'A_3'; -- match exactly one character
		
		6)WHERE Code LIKE 'A___2'; -- match exactly three character

		imp note: 
		between A and L =  '[a-l]%'
		starts with C or D = [CD]%
*/


select * from Employees_US


--1) Find Employees whose Last Name starts with 'S'.
SELECT * FROM Employees_US WHERE LastName LIKE 'S%'


--2) Find Employees whose First Name ends with 'a'.
SELECT * FROM Employees_US WHERE FirstName LIKE '%a'

--3) Find Employees whose Department contains 'Eng'.
SELECT * FROM Employees_US WHERE Department LIKE '%Eng%'

--4) Find Employees whose Last Name is exactly 5 characters long.
SELECT * FROM Employees_US WHERE LastName LIKE '_____'

--5) Find Employees whose First Name starts with 'C' or 'D'.
SELECT * FROM Employees_us WHERE FirstName LIKE '%C' OR LIKE '%D'
SELECT * FROM Employees_US WHERE FirstName LIKE '[CD]%'
SELECT * FROM Employees_us WHERE FirstName LIKE '%C%' OR LastName LIKE '%D%'

--6) Find Employees whose Last Name contains 'son'.
SELECT * FROM Employees_US WHERE LastName LIKE '%son%'

--7) Find Employees whose First Name contains the letter 'i' as the second character.
select * from employees_us where firstname like '_i%'

--8) Find Employees whose Last Name starts with any letter between 'A' and 'L'.
select * from employees_us where lastname like '[a-l]%'

--9) Find Employees whose First Name does not contain 'o'.
select * from employees_us where firstname not like '%o%'

--10) Find Employees whose Last Name ends with 'a' and is exactly 5 characters long.
select * from employees_us where lastname like '____a'

--11) Find Employees whose Department starts with 'Mar' and ends with 'ing'.
select * from employees_us where department like 'mar%ing'

--12) Find Employees whose First Name has an 'a' in the third position.
select * from employees_us where firstname like '__a%'

--13) Find Employees whose Last Name starts with 'Br' or 'Bl'.
select * from employees_us where lastname like 'br%' or lastname like 'bl%'

--14) Find Employees whose First Name starts with a vowel.
select * from employees_us where firstname like '[aeiou]%'

--15) Find Employees whose First Name does not start with a vowel.
select * from employees_us where firstname not like '[^aeiou]%'

--16) Find Employees whose First Name starts with a consonant.
select * from employees_us where firstname like '[^aeiou]%'
