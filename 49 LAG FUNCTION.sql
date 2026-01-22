SELECT * FROM ProfitData

-- To add a new column that shows previous month's profit for each product

SELECT *,
LAG(Profit) OVER(PARTITION BY Product ORDER BY MonthNumber) [Prv. Profit]
FROM [ProfitData]



/*
We don't want roduct column in the output but we want each month's total profit to be shown by monthnumber & monthname,
Also a new column should be added to show previous month's total profit
*/

SELECT MonthName,MonthNumber,
SUM(Profit) [TotalProPerMonth],
LAG(SUM(Profit)) OVER(ORDER BY MonthNumber) [PreMonProfit]
FROM ProfitData
GROUP BY MonthName, MonthNumber
ORDER BY MonthNumber
