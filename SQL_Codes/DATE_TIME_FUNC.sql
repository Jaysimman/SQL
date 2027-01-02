/*
Date and time functions
|--------------| |--------------|
  2026-12-31		16:20:10
  |---||-||-|		|-||-||-|
    Y  M  D          H  M  S
|--------------------------------|
        TIMESTAMP(mysql,Postgres, oracle)
        DATETIME (MSSQL SERVER)
*/
USE SalesDB;

SELECT 
OrderID,
OrderDate, -- DATE FROM A COLUMN TABLE
ShipDate,
CreationTime
FROM Sales.Orders;


SELECT 
OrderID,
CreationTime,
'2026-12-31' AS HARDCODED, -- HARDCODED CONSTANT STRING VALUE
GETDATE() TODAY 
FROM Sales.Orders

/*
------- Date & Time Functions

1. Part Extraction :Day, Month, Year, Datepart, DateName, Dateturnc, Eomonth.
2. Format & Casting: Format, Convert, Cast.
3. Calculations: DateAdd, DateDiff.
4. Validation: ISdate

*/

-- Part extractions | Day | Month | Year

SELECT
    OrderID,
    CreationTime,
    YEAR(CreationTime) Year,
    MONTH(CreationTime) Month,
    DAY(creationTime) Day
FROM SalesDB.Sales.Orders

-- Part extractions | Datepart |

SELECT
-- Datatype of DATEPART is Integer
    OrderID,
    CreationTime,
    DATEPART(YEAR, CreationTime) Year_DP,
    DATEPART(MONTH, CreationTime) Month_DP,
    DATEPART(DAY, CreationTime) Day_DP,
    DATEPART(HOUR, CreationTime) Hour_DP,
    DATEPART(MINUTE, CreationTime) Minute_DP,
    DATEPART(SECOND, CreationTime) Seconds_DP,
    DATEPART(QUARTER, CreationTime) Quarter_DP,
    DATEPART(WEEK, CreationTime) Week_DP,
    DATEPART(WEEKDAY, CreationTime) Week_day_DP -- It tells day like sun, mon. 1-sun .. 7-sat
FROM SalesDB.Sales.Orders

-- Part extractions | Datepart |

SELECT
-- Datatype of DATENAME is string 
    OrderID,
    CreationTime,
    DATENAME(MONTH, CreationTime) Month_DN,
    DATENAME(WEEKDAY, CreationTime) Day_DN, -- Returns day like sun, mon,
    DATENAME(DAY, CreationTime) Days_DN, -- Returns Date 1-30 or 1-31
    DATENAME(YEAR, CreationTime) Year_DN
FROM SalesDB.Sales.Orders

/*
Part extractions | Datetrunc |

|--------------| |--------------|
  2026-12-31		16:20:10
  |---||-||-|		|-||-||-|
    Y  M  D          H  M  S
|--------------------------------|

look into this "2026-12-31 16:20:10  as date" here 

if i gave 
DATETRUNC(MINUTE,'date') --> 2026-12-31 16:20:10 --> becomes 2026-12-31 16:20:00

if i gave 
DATETRUNC(HOUR,'date') --> 2026-12-31 16:20:10 --> becomes 2026-12-31 16:00:00

if i gave 
DATETRUNC(DAY,'date') --> 2026-12-31 16:20:10 --> becomes 2026-12-31 00:00:00

if i gave 
DATETRUNC(MONTH,'date') --> 2026-12-31 16:20:10 --> becomes 2026-12-01 00:00:00 --> cz we dont have a day
called 00 so instead it converts -01

if i gave 
DATETRUNC(YEAR,'date') --> 2026-12-31 16:20:10 --> becomes 2026-01-01 00:00:00 --> cz we dont have a Month
called 00 so instead it converts -01

*/

SELECT
    OrderID,
    CreationTime,
    DATETRUNC(MINUTE, CreationTime) Minute_DT,
    DATETRUNC(HOUR, CreationTime) Hour_DT,
    DATETRUNC(DAY, CreationTime) DAY_DT,
    DATETRUNC(MONTH, CreationTime) Month_DT,
    DATETRUNC(YEAR, CreationTime) Year_DT
FROM SalesDB.Sales.Orders


/*
the importance of DATETRUNC is we can able to use it in aggregate functions to count it as month wise,
year wise,

let us see an example
*/

SELECT
    COUNT(*) AS NO_OF_MONTH,
    DATETRUNC(MONTH, CreationTime) Month
FROM SalesDB.Sales.Orders
GROUP BY  DATETRUNC(MONTH, CreationTime);


-- EOMONTH: GIVES LAST DAY OF A MONTH

SELECT
    CreationTime,
    EOMONTH(CreationTime) END_OF_MONTH
FROM SalesDB.Sales.Orders;

-- How to get a start of a month
SELECT
    CreationTime,
    DATETRUNC(MONTH,CreationTime) MONTH_DT, -- it returns 1st day of month
    CAST(DATETRUNC(MONTH,CreationTime) AS DATE) MONTH -- Now it ignore time part and gives only date
FROM SalesDB.Sales.Orders;

/* use case of part extraction:
1. Data Aggreagation and reporting
2. Data filtering
*/

-- How many orders were placed each year
SELECT
COUNT(*) AS Number_of_year,
YEAR(CreationTime) AS Year
FROM SalesDB.Sales.Orders
GROUP BY YEAR(CreationTime);

-- How many orders were placed each month

SELECT
COUNT(*) AS Number_of_MONTH,
MONTH(CreationTime) AS Month
FROM SalesDB.Sales.Orders
GROUP BY MONTH(CreationTime);
-- BY USING FULL NAME OF MONTH
SELECT
COUNT(*) AS Number_of_MONTH,
DATENAME(MONTH, CreationTime) Month_DN
FROM SalesDB.Sales.Orders
GROUP BY DATENAME(MONTH, CreationTime);

-- Show all orders that were placed during the month of february

SELECT
COUNT(*) AS Number_of_MONTH,
DATENAME(MONTH, OrderDate) Month_DN
FROM SalesDB.Sales.Orders
where DATENAME(MONTH, OrderDate) = 'February'
GROUP BY DATENAME(MONTH, OrderDate);

-- but the best practice is filtering a data using int is faster than string

SELECT
COUNT(*) AS Number_of_MONTH,
DATENAME(MONTH, OrderDate) Month_DN
FROM SalesDB.Sales.Orders
WHERE MONTH(OrderDate) = 2 -- AVOID USING DATENAME FOR FILTERING DATA, INSTEAD USE DATEPART 
GROUP BY DATENAME(MONTH, OrderDate);


/*
                            DATA TYPE
DAY MONTH YEAR DATEPART --> INT
               DATENAME --> STRING
              DATETRUNC --> DATE TIME
                EOMONTH --> DATE

WHICH PART IS USING IS BEST : 'SEE OBSEDIAN'
PATH: ' SQL/Pictoral_Notes/DATETIMEFUNC.excalidraw
*/

/* 

Format & Casting: Format, Convert, Cast.

we have 3 formats 
    1. YYYY-MM-dd  --> International standards (SQL server use this)
    2. MM-dd-YYYY  --> USA standards
    3. dd-MM-YYYY  --> European standards

  FORMAT
  2027-01-02
    1. Format 
        1. MM/dd/yy --> 01/02/27
        2. MMM yyyy  --> JAN 2027
    2. Convert
        1. 6  --> 02 JAN 27
        2. 112 -> 20270102
  Number
    1234567.89
        1. Format : 1. N -> 1,234,567.89
                    2. C -> $ 1,234,567.89
                    3. P -> 1,234,567.00 %

CASTING: Convert data types from one to another
eg: 
    string '123' to int 123
    Date 2027-01-02 to string 2027-01-02
    string 2027-01-02 to Date 2027-01-02

 we can change it by using 2 functions called cast and convert function

 FORMAT SYNTAX: 
    FORMAT(value, format, [Culture]) the third one is optional
    eg: 
        FORMAT(OrderDate, 'dd/MM/yyyy')
        FORMAT(OrderDate, 'dd/MM/yyyy', 'ja-JP')
        FORMAT(1234.56, 'D', fr-FR)
            if we not specify any cultural format it use 'default en-us'
*/

SELECT
    OrderID,
    OrderDate,
    FORMAT(OrderDate, 'dd') dd,
    FORMAT(OrderDate, 'ddd') dd,
    FORMAT(OrderDate, 'dddd') dd,
    FORMAT(OrderDate, 'MM') MM,
    FORMAT(OrderDate, 'MMM') MMM,
    FORMAT(OrderDate, 'MMMM') MMMM,
    FORMAT(OrderDate, 'MM-dd-yyyy') USA_DAY,
    FORMAT(OrderDate, 'dd-MM-yyyy') EU_DAY
FROM SalesDB.Sales.Orders

/* show creation time using the following format 
Day wed Jan Q1 2025 12:34:56 PM */

SELECT
    OrderID,
    CreationTime,
    'Day ' + FORMAT(CreationTime, 'ddd MMM') + ' Q' + DATENAME(QUARTER, CreationTime) + FORMAT(CreationTime, ' yyyy hh:mm:ss tt')
FROM SalesDB.Sales.Orders

/*

Formatting use case
    1. Data Aggregations
    2. Data standardization
        We need take lot of data from CSV,API, otherDBs to store in our DB in a correct standard format.
*/

-- Data Aggregations

SELECT
FORMAT(CreationTime, 'MMM yyyy') as month_wise,
COUNT(*) AS tot_mon
FROM SalesDB.Sales.Orders
GROUP BY FORMAT(CreationTime, 'MMM yyyy');


-- Convert: Converts a date or time value to a different data type and formats the value
-- syntax
--      : CONVERT(data_type, value, [style])  default style is 0 and mentioning style is optional
--          eg :CONVERT(int, '123')
--              CONVERT(VARCHAR, OrderDate, 34) --> 34 is style

SELECT CONVERT(INT, '123') AS [STRING TO INT CONVERTED VAL],
CONVERT(DATE, '01-02-2027') AS [STRING TO DATE CONVERTED VAL],
CreationTime,
CONVERT(DATE, CreationTime) AS [DATETIME TO DATE CONVERTED VAL],
CONVERT(VARCHAR, CreationTime, 32) AS [USA STD Style:32]
FROM SalesDB.Sales.Orders;

-- CAST : CONVERTS A VALUE TO A SPECIFIC DATA TYPE
-- CAST SYNTAX: CAST(value AS Data_type)

SELECT CAST('123' AS INT) AS [casted value];
SELECT CAST('02-01-2027' AS DATE) AS [CASTED STR TO DATE];
SELECT CAST('02-01-2027' AS DATETIME2) AS [CASTED STR TO DATETIME2];
SELECT CAST(123 AS VARCHAR) AS [CASTED INT TO STR];

/*
------------- FORMAT VS CONVERT VS CAST------------------------
                CASTING                 FORMATING
   CAST : ANY TYPE TO ANY TYPE      NO FORMATING
CONVERT : ANY TYPE TO ANY TYPE      FORMAT ONLY DATE & TIME
 FROMAT : ANY TYPE TO ONLY STR      FORMAT DATE & TIME & NUMBERS
*/

-- Date calculations DATEADD() & DATEDIFF()

-- DATEADD(): Allow us to add or subract a specific time interval to/from a date
-- syntax: DATEADD(part, interval, date)
-- eg DATEADD(year, 2 , OrderDate)
--    DATEADD(month, -4 , OrderDate)

SELECT 
    OrderID,
    OrderDate,
    DATEADD(YEAR,2,OrderDate) AS [2 Added YR],
    DATEADD(MONTH,3,OrderDate) AS [3 Added MONTH],
    DATEADD(DAY,-10,OrderDate) AS [10 Days SUBRACTED]
FROM SalesDB.Sales.Orders

-- DATEDIFF(): Shows diff b/w specific time interval to/from a date
-- syntax: DATEDIFF(part, Start_Date, end_date)

SELECT 
    EmployeeID,
    BirthDate,
    DATEDIFF(YEAR,BirthDate,GETDATE()) AS AGE
FROM SalesDB.Sales.Employees

-- find the avg shipping duration in days for each month

SELECT
    MONTH(OrderDate) AS month,
    AVG(DATEDIFF(DAY,OrderDate,ShipDate)) AS [AVG DAYS]
FROM SalesDB.Sales.Orders
GROUP BY MONTH(OrderDate);

-- Find the number of days b/w each order and previos order

SELECT
    OrderDate,
    LAG(OrderDate) OVER (ORDER BY OrderDate) AS PRE_ORD_DATE,
    DATEDIFF(DAY,LAG(OrderDate) OVER (ORDER BY OrderDate), OrderDate) AS TOT_DIFF
FROM SalesDB.Sales.Orders;

-- Validation : checks if a value is a valid date returns 1 if its valid o if its not valid.

SELECT ISDATE('124') AS DATECHECK1;
SELECT ISDATE('2027-02-01') AS DATECHECK2;
SELECT ISDATE('2027') AS DATECHECK3;
SELECT ISDATE('01-02-2027') AS DATECHECK1; -- IT RETURNS 0 CZ it accepts only std format