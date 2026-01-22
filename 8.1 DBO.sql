SELECT * FROM INFORMATION_SCHEMA.TABLES


/*
Catalog (Database)
   ├── Schemas (dbo, sales, hr, etc.)
   │       └── Tables, Views, Procedures, Functions
*/

SELECT name AS DatabaseName,
       suser_sname(owner_sid) AS DatabaseOwner
FROM sys.databases
WHERE name = 'EMPLOYEE_DETAILS';
