/*
JOINS :- Joining more than one table

why we need to Join the tables?
	
	1. Recombine data : consider we have a sperate tables for customer, address, orders, reviews
						by combining this we got a "complete big picture" that all the customers details
						in one.
	
	2. Data Enrichment: "Getting extra data" consider we have "customer table" as "master table" and we have
						 "zip codes" as a "reference table" AKA "Look-up table" by adding these two table the
						 final table gets enhanced this is called Data Enrichment.
	
	3. check for existence: "FILTERING" consider we have "customer table" as "master table" and we have
							"orders table" as a "look-up table", I want the details of customer didn't placed
							any order using look-up table values similarly we can also able to fliter the
							customer who placed the orders.
*/

/*
TYPES OF JOINS
  Basics
	1. No Join
	2. Inner Join
	3. Left Join
	4. Right Join
	5. Full Join

  Advanced
	1. Left Anti Join
	2. Right Anti Join
	3. Full Anti Join
	4. Cross Join

	NOTE : "SEE OBSEDIAN FOR PICTURE DIAGRAM" 
	PATH: SQL/Picture_Notes/Joins.excalidraw
*/

-- 1. No Join
-- Retrive all data from customers and orders as seperate results.

SELECT * FROM customers;

SELECT * FROM orders;

-- Get all customers along with their orders including those without orders;
-- Orders of the table is important

SELECT * 
FROM
customers c 
LEFT JOIN orders o
ON c.id = o.customer_id;

-- Get all customers along with their orders including orders without matching without customers;
-- Orders of the table is important

SELECT 
	o.order_id,
	o.customer_id,
	o.order_date,
	c.first_name,
	c.country
FROM
customers c
RIGHT JOIN orders o
ON  c.id = o.customer_id; 

-- Get all cutomers and all orders even their is no match
-- THE ORDER OF THE TABLE DOESN'T IMPORTANT

SELECT 
	*
FROM
customers c
FULL JOIN orders o
ON  c.id = o.customer_id; 

-- LEFT ANTI JOIN
-- Get all the customers who doesn't place any orders

SELECT
*
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
WHERE o.order_id IS NULL;

-- RIGHT ANTI JOIN
-- Get all the orders without matching customers

SELECT
*
FROM customers AS c
RIGHT JOIN orders AS o
ON c.id = o.customer_id
WHERE c.id IS NULL;

-- Get all the orders without matching customers USING LEFT ANTI JOIN

SELECT
*
FROM orders AS o 
LEFT JOIN customers AS c
ON c.id = o.customer_id
WHERE c.id IS NULL;

-- Find customers without orders and orders without customer USING FULL ANTI JOIN
-- ORDER OF THE TABLE DOESN'T MATTER HERE
 
SELECT
*
FROM customers AS c  
FULL JOIN orders AS o
ON c.id = o.customer_id
WHERE 
c.id IS NULL 
OR
o.customer_id IS NULL ;


-- TASKS

-- GET ALL CUSTOMERS ALONG WITH THE ORDERS, BUT ONLY FOR CUSTOMERS WHO HAVE PLACED AN ORDER
-- WITHOUT USING INNER JOIN

SELECT * FROM customers c
FULL JOIN orders o
ON c.id = o.customer_id
WHERE NOT o.customer_id IS NULL 
AND
NOT c.id IS NULL;

-- CROSS JOIN
-- HERE ALL THE POSSIBLE COMBINATIONS ARE TRIED BY SQL WE HAVE 5 ROWS IN CUSTOMERS TABLE 4 ROWS IN ORDERS
-- TABLE SO 5 X 4 = 20 IT COMBINES.
-- Generate all possible combinations for customers and orders
SELECT * FROM
customers
CROSS JOIN orders;

-- MULTI JOIN
/* Using salesDB, Retrive a list of all orders, along with the related customer, product and employee
details
For each orders display
	- Order id,
	- customer's name,
	- product name,
	- sales,
	- product price,
	- sales person name
*/

USE SalesDB;

SELECT * FROM Sales.Customers
SELECT * FROM Sales.Employees
SELECT * FROM Sales.Orders
SELECT * FROM Sales.OrdersArchive
SELECT * FROM Sales.Products

SELECT 
	o.OrderID,
	o.Sales,
	c.FirstName AS Customer_name,
	p.Product,
	p.Price,
	e.FirstName	AS Sales_Person_name
FROM Sales.Orders AS o
LEFT JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID
LEFT JOIN Sales.Products AS p
ON p.ProductID =o.ProductID
LEFT JOIN Sales.Employees AS e
ON e.EmployeeID = o.SalesPersonID;