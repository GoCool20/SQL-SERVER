SELECT * FROM Sales

SELECT 
PaymentMethod,
SUM(TotalAmount)[TotalSum]
FROM Sales
GROUP BY PaymentMethod


SELECT 
ProductID, PaymentMethod,
SUM(TotalAmount)[TotalAmount]
FROM Sales
GROUP BY ProductID, PaymentMethod;