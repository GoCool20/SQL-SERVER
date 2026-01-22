SELECT * FROM DBO.Sales

SELECT SUM(Quantity)[Quantity Sum], SUM(TotalAmount) [Total Amount] FROM Sales


SELECT AVG(Quantity) [Quantity Average] FROM Sales

SELECT AVG(Quantity)[Average Quantity], AVG(TotalAmount) [Average Amount] FROM DBO.Sales


-- SUM OF QUANTITY, SUM OF TOTALAMOUNT, AVG OF QUANTITY, AVG OF TOTAL AMOUNT FOR EACH DISTINCT PRODUCT

SELECT 
ProductID,
SUM(Quantity) [Total Quantity], 
SUM(TotalAmount)[TotalAmtSUM],
AVG(Quantity) [QuantityAverage], 
AVG(TotalAmount)[TotalAmtAverage]
FROM Sales
GROUP BY ProductID



--SUM OF QUANTITY, SUM OF AMOUNT, AVG OF QUANTITY AND AVG OF AMOUNT FOR DISTINCT ProductID and StoreID
SELECT
ProductID,StoreID,
SUM(Quantity)[Quantity SUM],
SUM(TotalAmount)[Amount SUM],
AVG(Quantity)[Quantity AVG],
AVG(TotalAmount)[Amount AVG]
FROM Sales
GROUP BY ProductID, StoreID


--COUNT FUNCTION TO COUND ALL RECORDS IN TABLE
SELECT COUNT(*)[TOTALRECORDS] FROM Sales

--COUNT FUNCTION TO COUNT SPECIFIC COLUMN (COUNT FUNCTION DOES NOT COUNT THE NULL RECORDS IF IT USED FOR SPECIFIC COLUMN)
SELECT COUNT(PaymentMethod)[Payment Cound] FROM Sales

--DISTINCT COUNT
SELECT COUNT(DISTINCT PaymentMethod) [PayementMethodCount] FROM Sales
SELECT COUNT(DISTINCT ProductID) [PayementMethodCount] FROM Sales

--COUNT PAYMENT WITH GROUP BY CLAUSE
SELECT PaymentMethod, COUNT(PaymentMethod)[PaymentMethod] FROM Sales
GROUP BY PaymentMethod

--COUNT PAYMENT METHOD WITH * SO WE CAN GET THE RECORDS OF NULL ALSO
SELECT PaymentMethod, COUNT(*)[PaymentMethod] FROM Sales
GROUP BY PaymentMethod
