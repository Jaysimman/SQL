-- COMPARISION OPERATORS

-- 1. Retrive all customers from Germany

SELECT * FROM customers
WHERE country = 'Germany';

-- 2. Retrive all customers who are not from Germany

SELECT * FROM customers
WHERE country != 'Germany';

-- OR --

SELECT * FROM customers
WHERE country <> 'Germany';

-- 3. Retrive all the customers whose score is greater than 500

SELECT * FROM customers
WHERE score > 500;

-- 4. Retrive all the customers whose score is greater or equal to or more 500

SELECT * FROM customers
WHERE score >=500;

-- 5. Retrive all the customers whose score is less than 500

SELECT * FROM customers
WHERE score < 500;

-- 6. Retrive all the customers whose score is less than or equal to 500

SELECT * FROM customers
WHERE score <= 500;

-- LOGICAL OPERATORS

-- 1. Retrive all the customers who are from USA and their score is greater than 500

SELECT * FROM customers
WHERE country = 'USA' AND score > 500;


-- 2. Retrive all the customers who are either from USA or their score is greater than 500

SELECT * FROM customers
WHERE country = 'USA' OR score > 500;

-- 3. Retrive all the customers with the score not less than 500

SELECT * FROM customers
WHERE NOT score < 500;

-- RANGE OPERATOR

-- 1. Retrive all the customers whose score falls in the range between 100 to 500

SELECT * FROM customers
WHERE score BETWEEN 100 AND 500;

-- NOTE: IN OTHER WAYS WE CAN SOLVE THIS USING LOGICAL OPERATOR

SELECT * FROM customers
WHERE score >=100 AND score <=500;

-- MEMBERSHIP OPERATOR

-- 1. Retrive all the customers from either Germany or USA

SELECT * FROM customers
WHERE country IN ('Germany','USA');

-- NOTE: IN OTHER WAYS WE CAN SOLVE THIS USING LOGICAL OPERATOR

SELECT * FROM customers
WHERE country = 'Germany' or country = 'USA';

-- SEARCH OPERATOR

/*
To understand search opertor we need to know how it works

KEYWORD: LIKE

PATTERNS: %, _

Let us see an example 

1. M% -> which means "It must be start with "M" and it doesn't care about the following"
			eg: Martin
				Maria
2. %in -> which means "It must be end with "in" and it doesn't care about the preceeding".
			eg: Martin
				Dustin
3. %r% -> which means " It doesn't care about preceeding and following but in somewhere r is must be placed
			eg: Ramya
				Peter
				Maria
4. __b% ->which means "The 1st two character is not a matter it may be anything but the 3rd character must
be "b" after b it may be anything
			eg: albert -> 3rd character b
				rob -> condition satisfy 3rd character b
				Abel -> b comes in 2nd character so condition not satisfied, it gets rejected
*/

-- Find all customers whose name starts with M

SELECT * FROM customers
WHERE first_name LIKE 'M%';

-- Find all customers whose name ends with n

SELECT * FROM customers
WHERE first_name LIKE '%n';

-- Find all customers whose name contains with r

SELECT * FROM customers
WHERE first_name LIKE '%r%';

-- Find all customers whose name has r in the 3rd Positon

SELECT * FROM customers
WHERE first_name LIKE '__r%';