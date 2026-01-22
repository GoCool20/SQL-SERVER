SELECT * FROM Sales;

SELECT * FROM Sales
WHERE TotalAmount<160;

SELECT ProductID, 
SUM(TotalAmount) [Total Sales]
FROM Sales
GROUP BY ProductID
HAVING SUM(TotalAmount)>100


SELECT ProductID, 
SUM(TotalAmount) [Total Sales]
FROM Sales
WHERE TotalAmount<160
GROUP BY ProductID
HAVING SUM(TotalAmount)>100
ORDER BY ProductID DESC

-- SORT WITH ASCENDING ORDER
SELECT ProductID, 
SUM(TotalAmount) [Total Sales]
FROM Sales
WHERE TotalAmount<160
GROUP BY ProductID
HAVING SUM(TotalAmount)>100
ORDER BY SUM(TotalAmount) ASC --ASC DOES NOT NEED TO WRITE BY DEFAULT IT SORTS WITH ASCENDING ORDER
