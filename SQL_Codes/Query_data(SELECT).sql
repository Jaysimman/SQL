-- Retrive all the data from the customer column
SELECT *
FROM customers;

-- Retrive Customn column from the table
SELECT
	first_name,
	country,
	score
FROM customers;

-- Retrive all the data's only from the country 'USA'
SELECT *
FROM customers
WHERE country='USA';

-- order all the data in the table by using score in ascending values
SELECT *
FROM customers
ORDER BY score;

-- order all the data in the table by using score in decending values
SELECT *
FROM customers
ORDER BY score DESC;

-- order all the data in the table by using nested sorting [score in decending values as well as asc in country]
SELECT *
FROM customers
ORDER BY country,score DESC;

-- Find the total score of each country
SELECT 
	country,
	sum(score) AS total_score
FROM customers
GROUP BY country

-- find the total scores and total number of customers for each country
SELECT
	country,
	COUNT(first_name) as total_customers,
	SUM(score) as total_score
FROM customers
GROUP BY country;

/* find the average score for each country considering only customers with a
score not equal to 0 and return only those countries with an average score
greater than 430*/

SELECT
	country,
	AVG(score) as avg_score
FROM
customers
WHERE score !=0
GROUP BY country
HAVING AVG(score)>430;

-- Return Unique list of all countries
SELECT DISTINCT
	country
FROM
customers;

-- Retrive only three customers
SELECT TOP 3
*
FROM customers;

-- Retrive the top three customers with the highest score
SELECT TOP 3
*
FROM customers
ORDER BY score DESC;

-- Retrive the lowest two customers based on the score
SELECT TOP 2
*
FROM customers
ORDER BY score;

-- Get the two most recent orders from orders table
SELECT TOP 2
*
FROM orders
ORDER BY order_date DESC;

-- SQL Techniques 

-- 1. static(Fixed) value
SELECT 123; -- these values not stored anywere in the data base
SELECT 123 as static_number;

-- 2. static value
SELECT
	id,
	first_name,
	'New Name' as etho_per
from customers;

-- 3. Highlight and execute
SELECT 
*
FROM customers
WHERE country = 'Germany';