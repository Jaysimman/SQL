/*
Vertify the SQL Functions diagram to understand more about SQL functions
PATH: SQL/Picture_Notes/SQL_Functions.excalidraw

We are going to Jump into Single_Row_functions

The 1st functions is

- String functions
	String functions are catagories into 3 types in each type we have a differnt functions
		1. Manipulation - CONCAT, UPPER, LOWER, TRIM, REPLACE
		2. Calculation - LEN
		3. String Extractions - LEFT, RIGHT, SUBSTRING
*/

-- CONCAT
-- Combine customer name into a single name
SELECT 
	CONCAT(FirstName,' ',LastName) AS Customer_Name
FROM Sales.Customers;

-- UPPER & LOWER
-- Change the 1st name in uppercase and lastname in lowercase in customers table

SELECT 
	UPPER(FirstName) AS Capitalized_name,
	LOWER(LastName) AS Smaller_Name
FROM Sales.Customers;

-- Find Customers whose fisrt name contains leading or trailing spaces
USE MyDatabase;
SELECT
	first_name
FROM customers
WHERE first_name != TRIM(first_name);

-- Remove Dashes from phone_number

SELECT
'123-456-789' AS Phone_number,
REPLACE('123-456-789', '-', '') AS Cleaned_number;


-- Calculate the lengh of each customers_first_name

SELECT 
first_name,
LEN(first_name) AS Len_name
FROM customers;

-- Retrive the first two characters of each 1st name and last two character of first name

SELECT 
first_name,
LEFT(first_name,2) AS First_Two_char,
RIGHT(first_name,2) AS Last_Two_char
FROM customers;

-- Retrive the characters in between first name which index strats from 2nd character and ends in 4th.
-- syntax SUBSTRING(value,start,lenth)
SELECT 
first_name,
SUBSTRING(first_name,2,3) AS Substringed_char
FROM customers;

-- Retrive a list of customer's first name after removing the first character
SELECT 
first_name,
SUBSTRING(TRIM(first_name),2,LEN(first_name)) AS Removed_String
FROM customers;