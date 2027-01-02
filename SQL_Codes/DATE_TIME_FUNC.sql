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