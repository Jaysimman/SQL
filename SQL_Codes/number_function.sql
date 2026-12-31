/*

Round 2 --> 3.516 --> 3.51 and 6 is higer than 5 so 1 becames 2
Round 1 --> 3.516 --> 3.5 and and 1 is less than 5 so it remains same
Round 0 -> 3.516 ---> 4.0 and it becams 4

*/

SELECT 3.516 AS NUMBER,
ROUND(3.516,2) AS ROUND_NUMBER_1,
ROUND(3.516,1) AS ROUND_NUMBER_2,
ROUND(3.516,0) AS ROUND_NUMBER_3;

-- ABSOLUTE() : CONVERTS NEGATIVE TO POSITIVE VALUE
SELECT -2.1 AS NEGATIVE_NUMBER,
ABS(-2.1) AS POSITIVE_NUMBER;