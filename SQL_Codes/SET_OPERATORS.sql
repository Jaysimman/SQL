/*
SET OPERATORS

Best Practice for SET operator is we need to select all the columns that what we need to be used in order
to avoid data inconsistency and mis-match of data.

Types
	1. UNION : returns all distinct rows from both queries, removes duplicate rows from the result.
	2. UNION ALL : return all rows from both queries including duplicates [ Fasther than UNION ]
	3. EXCEPT : Returns all distinct rows from the 1st query that and not found in the 2nd query
	4. INTERCEPT : Returns only row that are common in both queries

Rules
	1. SET operator can be used almost in all clauses 
		WHERE | JOIN | GROUP BY | HAVING
	    ORDER BY is allowed only once at the end of the query
	2. The number of columns in each query must be same
	3. The dataTypes of the column in each query must be compatible
	4. The order of columns in each query must be the same.
	5. Common Aliases: Column name in the result set are determined by the column name specified in the 
		first set of query
	6. Correct columns: Even if all rules are met and SQL shows no errors, result may be incorrect
		 Incorrect column selection leads to incorrect result.
*/




-- Combine the data from employees and customers into one table

SELECT 
FirstName,
LastName
FROM Sales.Customers

UNION

SELECT
FirstName,
LastName
FROM Sales.Employees;


-- Combine the data from employees and customers into one table including duplicates

SELECT 
FirstName,
LastName
FROM Sales.Customers

UNION ALL

SELECT
FirstName,
LastName
FROM Sales.Employees;


-- Retrive  the data from employees who are not in the customers

SELECT 
FirstName,
LastName
FROM Sales.Employees

EXCEPT

SELECT
FirstName,
LastName
FROM Sales.Customers;

-- combine the common data from employees and  customers

SELECT 
FirstName,
LastName
FROM Sales.Employees

INTERSECT

SELECT
FirstName,
LastName
FROM Sales.Customers;

-- Orders are stored in seperate tables(orders and orders Archieve) combine all orders into one report 
-- without duplicate.

SELECT 
'orders' AS Orders_table,
[OrderID],
[ProductID],
[CustomerID],
[SalesPersonID],
[OrderDate],
[ShipDate],
[OrderStatus],
[ShipAddress],
[BillAddress],
[Quantity],
[Sales],
[CreationTime]
FROM Sales.Orders
UNION
SELECT
'orders_Archieve' AS Orders_table,
[OrderID],
[ProductID],
[CustomerID],
[SalesPersonID],
[OrderDate],
[ShipDate],
[OrderStatus],
[ShipAddress],
[BillAddress],
[Quantity],
[Sales],
[CreationTime]
FROM Sales.OrdersArchive
ORDER BY OrderID;