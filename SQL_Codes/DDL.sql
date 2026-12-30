-- create a new table called persons with columns: id, name, DOB, Phone

CREATE TABLE Persons(
	id INT NOT NULL,
	Person_name VARCHAR(50) NOT NULL,
	DOB DATE,
	Phone VARCHAR(15) NOT NULL
	CONSTRAINT pk_person PRIMARY KEY(id)
);

SELECT * FROM Persons;

-- add a new coulmn "email" to the table persons
ALTER TABLE Persons
ADD email VARCHAR(50) NOT NULL

SELECT * FROM Persons;

-- Remove the column Phone from the person table
ALTER TABLE Persons
DROP COLUMN Phone

SELECT * FROM Persons;

-- Delete the Table persons from the database
DROP TABLE Persons