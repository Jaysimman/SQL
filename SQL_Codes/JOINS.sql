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