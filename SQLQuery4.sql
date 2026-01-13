SELECT * FROM Orders;
SELECT * FROM [dbo].[People]
SELECT * FROM [dbo].[Returns]

-- Condition 1--
SELECT [Customer Name],Segment  FROM ORDERS
WHERE Segment = 'Corporate';

--Condition 2--
SELECT [Customer Name],Segment,Region FROM ORDERS
WHERE Segment = 'Consumer'AND Region = 'West';

--NOT EQUAL TO-- <> !=
SELECT [Customer Name],Segment,Region FROM ORDERS
WHERE Segment <> 'Corporate';

SELECT [Customer Name],Segment,Region FROM ORDERS
WHERE Segment != 'Corporate';

---GREATER THAN --- Find High Value Orders
SELECT [Order ID],Sales,Region FROM Orders
WHERE Sales > 5000;

--LESS THAN-- Find Quantity Less Than 3
SELECT [Order ID],Sales,Region,Quantity FROM Orders
WHERE Quantity < 3;

SELECT [Customer Name],Segment,Quantity FROM Orders
WHERE Quantity < 3;

--BETWEEN--Analyze Q2 2024 Sales ( 2024-04-01 and 2014-06-30)
SELECT [Order ID],[Order Date],[Product Name] FROM Orders
WHERE [Order Date] Between '2024-04-01' AND '2014-04-30';

SELECT [Order ID],[Order Date],[Product Name] FROM Orders
WHERE [Order Date] Between '2020-11-08' AND '2020-12-20';

---LIKE--Pattern Matching

% -WildCard
_ - Underscore
'Rayan%' -- Starts with Ryan
'%Jain' -- Ends with Jain
'%Jo%' -- Search the Data in the String
'_O%' -- Starts with _O

SELECT [Product Name],Sales FROM Orders
WHERE [Product Name] LIKE '%Phone'

SELECT [Product Name],Sales FROM Orders
WHERE [Product Name] LIKE '%Phone%'

SELECT [Product Name],Sales FROM Orders
WHERE Sales LIKE '500%'

------------------------------------------
--IN-- Multiple Items in a List
--Region - West,North,Central

--Find Multiple Region Sales Analysis--
SELECT Region,Sales FROM Orders
WHERE Region IN ('West','North','Central');

--Group By---

SELECT Region,SUM(Sales) FROM Orders
WHERE Region IN ('West','North','South')
GROUP BY Region

--IS NULL--
--Incomplete Records-- For City
SELECT [Order ID],[Customer Name],City FROM Orders
WHERE City IS NULL

--1001,Payal Preet, , 

--IS NOT NULL--
SELECT [Order ID],[Customer Name],City FROM Orders
WHERE City IS NOT NULL

--AND / OR
SELECT [Customer Name],Segment,Region FROM ORDERS
WHERE Segment = 'Consumer' OR Region = 'West';

--To Check if all there column are NLL in a row--
--USE AND Operator

SELECT * FROM Orders
WHERE CITY IS NOT NULL
AND
SALES IS NULL
AND
DISCOUNT IS NULL 
