-- WE NEED TO GROUP THE DATA BASED ON COLUMNS CATEGORY AND PRICE INTO DIFFERENT CATEGORIES I.E AFFORDABLE AND PREMIUS

SELECT *,
CASE 
	WHEN Category = 'Electronics' THEN 
		CASE WHEN Price >= 300 THEN 'Premium Furniture'
		ELSE 'Affordable Furniture'
		END
	WHEN Category = 'Furniture' THEN
		CASE WHEN Price >= 200 THEN 'Premium Accessories'
		ELSE 'Affordable Furniture'
		END
ELSE
		CASE WHEN Price >= 25 Then 'Premium Accessories'
		ELSE 'Affordable Furniture'
		END
END AS [GROUPS]
FROM Products


----------------------------------------SAME WITH ORDER BY------------------------------------------------------
SELECT *,
CASE 
	WHEN Category = 'Electronics' THEN 
		CASE WHEN Price >= 300 THEN 'Premium Furniture'
		ELSE 'Affordable Furniture'
		END
	WHEN Category = 'Furniture' THEN
		CASE WHEN Price >= 200 THEN 'Premium Accessories'
		ELSE 'Affordable Furniture'
		END
ELSE
		CASE WHEN Price >= 25 Then 'Premium Accessories'
		ELSE 'Affordable Furniture'
		END
END AS [GROUPS]
FROM Products
ORDER BY GROUPS ASC


---------------------------------------WITHOUT USING END--------------------------------
SELECT *,
CASE 
	WHEN Category = 'Electronics' THEN 
		CASE WHEN Price >= 300 THEN 'Premium Electronics'
		ELSE 'Affordable Furniture'
		END
	WHEN Category = 'Furniture' THEN
		CASE WHEN Price >= 200 THEN 'Premium Furniture'
		ELSE 'Affordable Furniture'
		END
	WHEN Category IN ('Accessories') THEN
		CASE WHEN Price >= 25 Then 'Premium Accessories'
		ELSE 'Affordable Furniture'
		END
END AS [GROUPS]
FROM Products
ORDER BY GROUPS ASC