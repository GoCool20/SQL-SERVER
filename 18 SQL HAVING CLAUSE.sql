-- HAVING CLAUSE ... GENERALLY USED WITH GROUP BY CLAUSE

/*
🌟 Why not use WHERE instead of HAVING?

Because:

WHERE filters rows BEFORE grouping
HAVING filters groups AFTER grouping

*/

-- TOTAL SALES, AVERAGE SALES, TOTAL QUANTITY, AVG QUANTITY FOR EACH DISTINCT PRODUCT
SELECT
ProductID,
SUM(TotalAmount)[Sum of Sales],
SUM(Quantity)[Total Quantity],
AVG(TotalAmount)[Avg Amount],
AVG(Quantity)[Avg Quantity]
FROM DBO.Sales
GROUP BY
ProductID
HAVING SUM(TotalAmount)<700 AND SUM(Quantity) = 21

