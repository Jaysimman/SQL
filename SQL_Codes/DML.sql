-- Inserting a values into the table

INSERT INTO customers(id, first_name, country, score)
VALUES
	(6, 'Jai', 'IND', 1000),
	(7, 'Vicky',NULL, 500);

SELECT * FROM customers;

-- We Can also insert values without mentioning column fields
-- TIP: Always list columns explicitly for clarity and maintainability
INSERT INTO customers
VALUES
	(8, 'SDR','Germany', NULL);

-- Inserting values to the specified columns
INSERT INTO customers (id,first_name)
VALUES
	(9,'Siva');
-- NOTE: COLUMNS NOT INCLUDED INSERT BECOME NULL(UNLESS A DEFAULT OR CONSTRAINT EXISTS)

-- Copy data from customers table to persons table

INSERT INTO Persons(id, Person_name,DOB, Phone)
SELECT 
id,
first_name,
NULL,
'UNKOWN'
FROM customers;

SELECT * FROM Persons;

-- Update a values to the table customers

SELECT * FROM customers;

-- NOTE: IF YOU GAVE WITHOUT WHERE STATEMENT IT'LL UPDATE ENTIRE COLUMN AND YOUR DATA WILL BE MESS UP
UPDATE customers
set score = 0
WHERE id = 8;


-- Update the score of customer id 9 to 0 and update the country uk

UPDATE customers
SET score = 0, country = 'UK'
WHERE id = 9;


-- update the score null whose customer id is 6,9

UPDATE customers
SET score = NULL
WHERE id = 6;

UPDATE customers
SET score = NULL
WHERE id = 9;

-- upadate all the customer with the null score to setting their score to 0

UPDATE customers
SET score = 0
WHERE score IS NULL;

-- upadate all the customer with the null country to setting their score to IND

UPDATE customers
SET country = 'IND'
WHERE country IS NULL;

-- Delete all customers with an id greater than 5
-- NOTE: WITHOUT WHERE ALL ROWNS WILL BE DELETED

DELETE customers WHERE id >5;

-- Delete all data from table persons;
DELETE FROM Persons;

-- OR --

TRUNCATE TABLE Persons;