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