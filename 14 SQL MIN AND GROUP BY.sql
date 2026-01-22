SELECT * FROM Sales

SELECT MIN(Quantity) [Minimum Quantity] FROM Sales

SELECT MIN(SaleDate) [Minimum Sale Date] FROM Sales

-- FOLLOWING THREE QUERY GIVES THE SAME OUTPUT.
SELECT MIN(PaymentMethod) [Minimum Payment Method] FROM Sales
SELECT MIN(PaymentMethod) AS [Minimum Payment Method] FROM Sales
SELECT MIN(PaymentMethod) Minimum FROM Sales
SELECT MIN(PaymentMethod) AS Minimum FROM Sales

SELECT PaymentMethod, MIN(TotalAmount) [Minimum Payment Method] FROM Sales
GROUP BY PaymentMethod

--SHOW MINIMUM TOTAL AMOUNT FOR EACH STORE
SELECT StoreID, MIN(TotalAmount) [Minimum Total Amount] FROM Sales
GROUP BY StoreID