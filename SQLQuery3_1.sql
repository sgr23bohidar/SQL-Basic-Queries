CREATE DATABASE STUDENT_INFO;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Age INT,
    Email VARCHAR(100)
);

SELECT * FROM Students

INSERT INTO Students_Details VALUES
( 1,'Amit Sharma',20,'amit.sharma@infy.com'),
( 2,'Priya Singh',21,'priya@bitiwise.com'),
( 3,'Rahul Mehra',24,'rahul.mehra@infy.com');

INSERT INTO Students_Details VALUES
(4,'Sneha Gupta',Null,'sneha.gupta@coachx.edu'),
(5,'Sagar Bohidar',30,'sgrbohidar@gmail.com'),
(6,'Sneha Roy',25,'sneha.roy@coachx.edu'),
(7,'Shiba',30,'shibanandan@gmail.edu'),
(8,'Lali',20,'lali@bitiwise.edu'),
(9,'Latika Kumari',25,'latika.kumari@coachx.edu'),
(10,'Chinu',31,'chinu.abhishek@infy');


ALTER TABLE Students
ADD PHONE BIGINT;

ALTER TABLE Students
DROP COLUMN PHONE;

ALTER TABLE Students
ALTER COLUMN StudentName CHAR(50);

EXEC sp_rename 'Students','Students_Details';

EXEC sp_rename 'Students_Details.StudentName','St_Name';

SELECT * FROM Students_Details

----------------------------------------
--DROP,DELETE,TRUNCATE

SELECT * FROM ORDERS

DROP TABLE ORDERS

SELECT * FROM PERSONS

SELECT * FROM Students_Details

DELETE FROM Students_Details
WHERE AGE = 20

DELETE FROM Students_Details
----------------------------------------

--INSERT ALL AGAIN

TRUNCATE TABLE Students_Details;  
