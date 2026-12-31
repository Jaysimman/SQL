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