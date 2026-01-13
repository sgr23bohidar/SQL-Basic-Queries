SELECT * FROM BRANCH
SELECT * FROM STUDENT


ALTER TABLE STUDENT
ALTER COLUMN STD_NAME VARCHAR(100);

DELETE FROM STUDENT

INSERT INTO BRANCH (BRANCH_ID, BRANCH_NAME, HOD, LOCATIONS, SEATS, ACCREDITATION, LAB_COUNT, STATUS) VALUES

(1, 'Computer Science', 'Dr. Sharma', 'Block A', 120, 'A+', 5, 'Active'),

(2, 'Mechanical', 'Dr. Verma', 'Block B', 100, 'A', 4, 'Active'),

(3, 'Electrical', 'Dr. Singh', 'Block C', 80, 'B+', 3, 'Active'),

(4, 'Civil', 'Dr. Gupta', 'Block D', 90, 'A', 4, 'Active'),

(5, 'Electronics', 'Dr. Rao', 'Block E', 110, 'A+', 5, 'Active'),

(6, 'Chemical', 'Dr. Nair', 'Block F', 60, 'B', 2, 'Inactive'),

(7, 'Biotech', 'Dr. Das', 'Block G', 70, 'A', 3, 'Active'),

(8, 'Information Tech', 'Dr. Pillai', 'Block H', 100, 'A+', 4, 'Active'),

(9, 'Aerospace', 'Dr. Roy', 'Block I', 50, 'B+', 2, 'Inactive'),

(10, 'Metallurgy', 'Dr. Mehta', 'Block J', 40, 'B', 2, 'Active');

INSERT INTO STUDENT(STD_ID, STD_NAME, BRANCH_ID, CITY_ID, AGE,ENROLLMENT_DATE, GPA, STATUS) VALUES

(101, 'Amit Kumar', 1, 201, 20, '2023-08-01', 8.5, 'Active'),

(102, 'Priya Singh', 2, 202, 21, '2022-07-15', 7.9, 'Active'),

(103, 'Rahul Verma', 3, 203, 22, '2021-09-10', 7.2, 'Active'),

(104, 'Sneha Gupta', 4, 204, 20, '2023-08-01', 8.8, 'Active'),

(105, 'Vikas Rao', 5, 205, 23, '2020-06-20', 6.9, 'Inactive'),

(106, 'Neha Das', 6, 206, 21, '2022-07-15', 7.5, 'Active'),

(107, 'Ankit Mehta', 7, 207, 19, '2024-01-10', 8.1, 'Active'),

(108, 'Ritu Nair', 8, 208, 22, '2021-09-10', 7.6, 'Active'),

(109, 'Sahil Roy', 9, 209, 20, '2023-08-01', 8.2, 'Inactive'),

(110, 'Kavya Pillai', 10, 210, 21, '2022-07-15', 7.8, 'Active');

-----------------------------------------------------------------------
--JOINTS

SELECT * FROM STUDENT
INNER JOIN
BRANCH
ON
STUDENT.BRANCH_ID = BRANCH.BRANCH_ID

--Aliases - Temporary name to the table

--INNER JOIN

SELECT * FROM STUDENT AS STD
INNER JOIN
BRANCH AS BR
ON
STD.BRANCH_ID = BR.BRANCH_ID

--LEFT JOIN
SELECT * FROM STUDENT AS STD
LEFT JOIN
BRANCH AS BR
ON
STD.BRANCH_ID = BR.BRANCH_ID

--RIGHT JOIN

SELECT * FROM STUDENT AS STD
RIGHT JOIN
BRANCH AS BR
ON
STD.BRANCH_ID = BR.BRANCH_ID

--FULL JOIN

SELECT * FROM STUDENT AS STD
FULL JOIN
BRANCH AS BR
ON
STD.BRANCH_ID = BR.BRANCH_ID


SELECT STD.BRANCH_ID,STD.ENROLLMENT_DATE,BR.BRANCH_NAME,BR.HOD 
FROM STUDENT AS STD
FULL JOIN
BRANCH AS BR
ON
STD.BRANCH_ID = BR.BRANCH_ID

---------------------------------------
--CROSS JOIN

SELECT * FROM STUDENT
CROSS JOIN
BRANCH -- No ON Condition is needed for this type of Join
-- M*N rows -- Cartesian Product

---Aggregation

SELECT * FROM Orders

SELECT SUM(Sales) AS Total_Sales
FROM Orders
---Where COndition--Optional

SELECT AVG(Profit) AS Total_Avg
FROM Orders

SELECT ROUND(AVG(Profit),2) AS Profit_Avg
FROM Orders
WHERE Category ='Technology'

SELECT CEILING(21.53); --22
SELECT FLOOR(21.53); --21

SELECT @@VERSION
SELECT @@LANGUAGE

--Group By/Where/Having

SELECT Segment,AVG(Profit) AS Total_Avg
FROM Orders
WHERE Category ='Technology'
GROUP BY Segment --Summarize/Aggregate
HAVING AVG(Profit) >30; ---Further filtering the Grouped Data

-------------------
--Where -- Filter
--Having -- Filter

SELECT BRANCH_NAME,SUM(SEATS) FROM BRANCH
GROUP BY BRANCH_NAME

--Region with Total Sales above 500000--

SELECT Region,SUM(Sales) AS Total_Sales 
FROM Orders
GROUP BY Region
HAVING SUM(Sales) > 500000

