SELECT * FROM Orders
----------------------------
--1.Label ordrs as 'Profitable' , 'Loss', 'Neutral'
SELECT [Order ID],Profit,
CASE
    WHEN Profit > 0 THEN 'PROFITABLE'   ---Condition
	WHEN Profit < 0 THEN 'LOSS'
	ELSE 'NEUTRAL'
	END As Profit_Status
FROM Orders

----------------------------
--2.Assign priority levels to the shipping modes
SELECT [Order ID],[Ship Mode],
CASE [Ship Mode]
	WHEN 'Same Day' THEN 'High'    -----Customization
	WHEN 'First Class' THEN 'Medium'
	ELSE 'Standard'
	END AS Priority  -- As with Column Name
FROM Orders

-----------------------------
--3.Flag orders eligible for discount ( Sales > 500 )
SELECT [Order ID],Sales,
CASE
	WHEN Sales > 500 THEN 'Yes' --Boolien
	ELSE 'No'
	END AS Discount_Flag
FROM Orders

------------------------------
--SUB QUERY---
--1.Find all orders where sales is highter than the avergae sales for all sales
--Normal Way
SELECT [Order ID],[Customer Name],SUM(Sales) AS Total_Sales,AVG(Sales) AS Avg_Sales
FROM Orders
GROUP BY [Order ID],[Customer Name]
HAVING SUM(Sales) > 5000

--Sub Query
SELECT [Order ID],[Customer Name],Sales  --Outer Query
FROM Orders
WHERE Sales >
(SELECT AVG(Sales) FROM Orders) --Inner Query

--2.Orders with sales above highest sales in 'BINDERS' subcategory
--Normal Query
SELECT [Order ID],[Customer Name],Sales,MAX(Sales) AS Max_Sales
FROM Orders
WHERE [Sub-Category] = 'BINDERS'
GROUP BY [Order ID],[Customer Name],Sales
HAVING MAX(Sales) > 5000 --If we have some filter

--Sub Query
SELECT [Order ID],[Customer Name],Sales FROM Orders
WHERE SALES >
(SELECT MAX(Sales) FROM Orders 
WHERE [Sub-Category] = 'BINDERS')
ORDER BY Sales DESC;

--3.Apps Paid by a method used in 'CARDIOLOGY' dept

SELECT AppointmentID,PatientID,PaymentMethod,Department 
FROM Appointments
WHERE Department = 'CARDIOLOGY'

SELECT AppointmentID,PatientID,PaymentMethod,Department
FROM Appointments
WHERE PaymentMethod
IN
(SELECT DISTINCT(PaymentMethod) FROM Appointments WHERE Department = 'CARDIOLOGY')

---------------------------------------

--SQL DATE AND STRING FUNCTIONS--
SELECT * FROM Orders

--DATEDIFF--
SELECT Region,
AVG(DATEDIFF(DAY,[Order Date],[Ship Date])) AS Ship_Days
FROM Orders
GROUP BY Region

---------------------
SELECT CAST( GETDATE() AS Date) AS CurrentDate-- CAST

------------
SELECT SYSDATETIME() AS CURRENTDATETIME

------------
--Filter Orders from last 7 Days

SELECT * FROM Orders
WHERE [Order Date] >= GETDATE() -10000

------------
--Extract week number from a DATE

SELECT [Order ID],[Order Date],
DATEPART(WEEK,[Order Date]) AS ORDER_WEEK
FROM Orders

----------
to_date(string,format) -- Convert a string to a date

to_char --Convert a date/number to a string in a format

--INDEX--
CREATE INDEX IDX_APPTS_DATE
ON
Appointments (APPOINTMENTDATE);

SELECT * FROM Appointments
WHERE AppointmentDate = '2024-01-10'

EXEC SP_HELPINDEX 'APPOINTMENTS';
