-- SELECT -> case -> when -> then -..-> else --> end as [columnName] -> FROM TableName
-- AFTER SELECTING COLUMNS (SELECT */COLUMN(S)) THE COMMMA (,) IS COMPULSORY.

SELECT * FROM Products

SELECT *,
CASE
	WHEN Price >500 THEN 'High'
	WHEN Price <=500 AND Price >= 250 THEN 'Medium'
	ELSE 'Low'
END AS [High/Medium/Low]
FROM Products

--------------------------TEST -----------------------
SELECT *,
CASE
	WHEN Price >500 THEN 'High'
	WHEN Price <=500 AND Price >= 250 THEN 'Medium'
END AS [High/Medium/Low]
FROM Products

--EXAMPLE 1:
-------------------------TEST-------------------------
SELECT *,
CASE
	WHEN Price >500 THEN 'High'
	WHEN Price <=500 AND Price >= 250 THEN 'Medium'
	ELSE 'Low'
END AS [High/Medium/Low]
FROM Products

--EXAMPLE 2:
-- PROVIDE PRIORITY TO EACH CATEGORY AND SORT THE DATA ACCORDING TO THAT PRIORITY
SELECT *,
CASE 
	WHEN Category in ('Electronics') then 1
	WHEN Category in ('Furniture') then 2
	ELSE 3
END
FROM Products

----------------------WITH ORDER BY --------------------
SELECT *,
CASE 
	WHEN Category in ('Electronics') then 1
	WHEN Category in ('Furniture') then 2
	ELSE 3
END AS Sorting
FROM Products
ORDER BY Sorting



