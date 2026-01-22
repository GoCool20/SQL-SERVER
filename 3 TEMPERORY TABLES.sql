-- SQL TEMPORARY TABLES

--note: In SQL Server, single quotes are used for string values, while double quotes are used for identifiers like column or table names if it contains space.

USE Employee_Details

SELECT * INTO #TEMP1
FROM [dbo].[Employees];


SELECT * INTO ##TEMP2
FROM [dbo].[Employees];
