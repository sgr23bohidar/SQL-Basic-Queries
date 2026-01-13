SELECT * FROM ORDERS;


----------

--1. Update the Shipping Mode for a Specific Order
--Question : Change the Ship Mode to 'First Class' for Order ID = 'CA-2020-152156'

UPDATE Orders
SET [Ship Mode] = 'First Class'
WHERE [Order ID] = 'CA-2020-152156';

SELECT [Order ID],[Ship Mode] FROM Orders
WHERE [Order ID] = 'CA-2020-152156';

--2. INCREASE DISCOUNT FOR ALL ORDERS IN A REGION
--Question : Increase the Discount to 0.2 for all Orders IN WEST Region

UPDATE Orders
SET Discount = 0.2
WHERE Region = 'WEST';

SELECT Discount,Region FROM Orders
WHERE Region = 'WEST';

--3. Update Multiple Column for a Customer
--Question : Change the City to 'San Francisco' and State to 'CA' for all Order by Customer 'Claire Gute'

UPDATE Orders
SET City = 'San Francisco', State = 'CA'
WHERE [Customer Name] = 'Claire Gute';

SELECT [Customer Name],CITY,STATE FROM Orders
WHERE [Customer Name] = 'Claire Gute';

--4. Bulk Update Sales Values
--Question : Increse the Sales by 10% for all orders in Technology Category

UPDATE Orders
SET Sales = Sales * 1.10
WHERE Category = 'Technology';

SELECT SALES,CATEGORY FROM Orders
WHERE Category = 'Technology';

------------
--ORDER BY CLAUSE

--1. List all orders sorted by Sales - DESC

SELECT [Order ID],[Customer Name],Sales,[Order Date] FROM Orders
ORDER BY Sales DESC;

--2.List Customer Alphabetically

SELECT [Customer Name],Region,[Order Date] FROM Orders
ORDER BY [Customer Name] ASC;

--3. Top Profitable Orders by Region

SELECT [Order ID],Region,Profit FROM Orders
ORDER BY Region ASC,Profit DESC;

--4. Orders by category and Sub-category

SELECT [Order ID],Category,[Sub-Category],Sales FROM Orders
ORDER BY Category,[Sub-Category],Sales DESC;

--5. Order Sorted by Discount then by sales

SELECT [Order ID],Discount,Sales FROM Orders
ORDER BY Discount DESC,Sales ASC;

----JOINS----
CREATE TABLE STUDENT
(
STD_ID INT PRIMARY KEY,
STD_NAME CHAR(10),
BRANCH_ID INT FOREIGN KEY REFERENCES BRANCH,
CITY_ID INT,
AGE INT,
ENROLLMENT_DATE DATE,
GPA DECIMAL,
STATUS VARCHAR(10),
);

-------
CREATE TABLE BRANCH
(
BRANCH_ID INT PRIMARY KEY,
BRANCH_NAME VARCHAR(100),
HOD VARCHAR(20),
LOCATIONS VARCHAR(100),
SEATS INT,
ACCREDITATION VARCHAR(10),
LAB_COUNT INT,
STATUS VARCHAR(10)
);

SELECT * FROM STUDENT
SELECT * FROM BRANCH

--------

