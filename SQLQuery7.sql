CREATE TABLE Posts (
    PostID INT PRIMARY KEY,
    UserID INT,
    UserName VARCHAR(50),
    Content VARCHAR(255),
    PostDate DATE,
    Likes INT,
    Comments INT,
    Shares INT,
    MediaType VARCHAR(20),
    Location VARCHAR(50)
);

INSERT INTO Posts (PostID, UserID, UserName, Content, PostDate, Likes, Comments, Shares, MediaType, Location) VALUES
(1, 101, 'Alice', 'Enjoying the sunshine!', '2025-06-01', 15, 3, 2, 'image', 'Delhi'),
(2, 102, 'Bob', 'Just finished a marathon!', '2025-06-01', 20, 4, 5, 'text', 'Mumbai'),
(3, 101, 'Alice', 'Best coffee in town.', '2025-06-02', 10, 2, 1, 'image', 'Delhi'),
(4, 103, 'Charlie', 'New blog post up!', '2025-06-02', 8, 1, 0, 'text', 'Bangalore'),
(5, 104, 'David', 'Throwback to vacation.', '2025-06-03', 25, 7, 4, 'video', 'Goa'),
(6, 105, 'Eva', 'Morning run.', '2025-06-03', 5, 0, 0, 'image', 'Chennai'),
(7, 102, 'Bob', 'Cooking at home.', '2025-06-04', 12, 3, 1, 'video', 'Mumbai'),
(8, 106, 'Fay', 'Reading a new book.', '2025-06-04', 9, 2, 2, 'text', 'Delhi'),
(9, 107, 'Grace', 'Art exhibition today.', '2025-06-05', 18, 5, 3, 'image', 'Bangalore'),
(10, 101, 'Alice', 'Yoga session complete.', '2025-06-06', 6, 1, 1, 'video', 'Delhi'),
(11, 104, 'David', 'Live music tonight.', '2025-06-06', 30, 8, 6, 'video', 'Goa'),
(12, 108, 'Helen', 'Sunset by the beach.', '2025-06-07', 14, 2, 2, 'image', 'Goa'),
(13, 105, 'Eva', 'Trying a new recipe.', '2025-06-07', 7, 1, 0, 'text', 'Chennai'),
(14, 102, 'Bob', 'Weekend getaway.', '2025-06-08', 22, 6, 4, 'image', 'Pune'),
(15, 101, 'Alice', 'Gardening day.', '2025-06-08', 11, 2, 1, 'text', 'Delhi');

SELECT * FROM Posts

--1.Total post and likes per user--

SELECT UserID,UserName,COUNT(*) AS TotalPosts,SUM(Likes) AS Totallikes
FROM Posts
GROUP BY UserID,UserName;

--2. Users with More Than 2 Posts--

SELECT UserID,UserName,COUNT(*) AS TotalPosts -- Every Post for each User
FROM Posts
GROUP BY UserID,UserName
HAVING COUNT(*) > 2; -- Filter the User

--3. Locations with Total Likes more than 25

SELECT Location,COUNT(*) AS Number_Post,SUM(Likes) As Total_Likes
FROM Posts
GROUP BY Location
HAVING SUM(Likes) > 25;

--4. Most Popular Media Type

SELECT MediaType,COUNT(*) AS Number_Post,SUM(Likes) AS Total_likes
FROM Posts
Group By MediaType
ORDER BY Total_likes DESC;

---Patients & Appointments

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Gender VARCHAR(10),
    Age INT,
    City VARCHAR(50),
    Country VARCHAR(50),
    RegistrationDate DATE,
    BloodGroup VARCHAR(5),
    InsuranceProvider VARCHAR(50),
    IsActive BIT
);

INSERT INTO Patients (PatientID, PatientName, Gender, Age, City, Country, RegistrationDate, BloodGroup, InsuranceProvider, IsActive) VALUES
(1, 'Alice', 'Female', 34, 'Delhi', 'India', '2023-01-05', 'A+', 'MediCare', 'TRUE'),
(2, 'Bob', 'Male', 41, 'Mumbai', 'India', '2022-12-20', 'B+', 'HealthPlus', 'TRUE'),
(3, 'Charlie', 'Male', 28, 'London', 'UK', '2023-02-14', 'O-', 'NHS', 'TRUE'),
(4, 'David', 'Male', 52, 'Toronto', 'Canada', '2023-03-10', 'AB+', 'LifeSecure', 'TRUE'),
(5, 'Eva', 'Female', 23, 'Delhi', 'India', '2023-04-01', 'A-', 'MediCare', 'FALSE'),
(6, 'Fay', 'Female', 45, 'Sydney', 'Australia', '2023-05-12', 'B-', 'AussieHealth', 'TRUE'),
(7, 'Grace', 'Female', 36, 'London', 'UK', '2023-06-08', 'O+', 'NHS', 'FALSE'),
(8, 'Helen', 'Female', 31, 'New York', 'USA', '2023-07-15', 'A+', 'BlueCross', 'TRUE'),
(9, 'Ian', 'Male', 27, 'Delhi', 'India', '2023-08-10', 'B+', 'HealthPlus', 'TRUE'),
(10, 'Jack', 'Male', 53, 'Toronto', 'Canada', '2023-09-03', 'O+', 'LifeSecure', 'TRUE'),
(11, 'Kathy', 'Female', 24, 'Sydney', 'Australia', '2023-10-11', 'AB-', 'AussieHealth', 'TRUE'),
(12, 'Leo', 'Male', 39, 'Delhi', 'India', '2023-11-05', 'A+', 'MediCare', 'FALSE'),
(13, 'Mona', 'Female', 29, 'London', 'UK', '2023-12-20', 'B-', 'NHS', 'TRUE'),
(14, 'Nina', 'Female', 32, 'Delhi', 'India', '2024-01-15', 'O+', 'HealthPlus', 'TRUE'),
(15, 'Oscar', 'Male', 44, 'New York', 'USA', '2024-02-09', 'A-', 'BlueCross', 'TRUE'),
(16, 'Paul', 'Male', 38, 'Toronto', 'Canada', '2024-03-12', 'AB+', 'LifeSecure', 'TRUE'),
(17, 'Quinn', 'Female', 27, 'Sydney', 'Australia', '2024-04-18', 'O-', 'AussieHealth', 'TRUE'),
(18, 'Rita', 'Female', 26, 'Delhi', 'India', '2024-05-23', 'B+', 'MediCare', 'TRUE'),
(19, 'Sam', 'Male', 31, 'London', 'UK', '2024-06-01', 'A+', 'NHS', 'TRUE'),
(20, 'Tina', 'Female', 25, 'New York', 'USA', '2024-07-07', 'B-', 'BlueCross', 'FALSE'),
(21, 'Uma', 'Female', 28, 'Delhi', 'India', '2024-08-14', 'O+', 'HealthPlus', 'TRUE'),
(22, 'Victor', 'Male', 30, 'Toronto', 'Canada', '2024-09-22', 'A+', 'LifeSecure', 'TRUE'),
(23, 'Wendy', 'Female', 27, 'Sydney', 'Australia', '2024-10-19', 'B+', 'AussieHealth', 'TRUE'),
(24, 'Xavier', 'Male', 35, 'London', 'UK', '2024-11-25', 'O-', 'NHS', 'TRUE'),
(25, 'Yara', 'Female', 24, 'Delhi', 'India', '2024-12-30', 'A+', 'MediCare', 'TRUE');

SELECT * FROM Patients

CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorName VARCHAR(50),
    AppointmentDate DATE,
    Department VARCHAR(30),
    Status VARCHAR(20),
    BillAmount DECIMAL(10,2),
    PaymentMethod VARCHAR(20),
    HospitalBranch VARCHAR(50),
    FollowUpRequired BIT,
    FOREIGN KEY (PatientID) REFERENCES Patients(PatientID)
);

INSERT INTO Appointments (AppointmentID, PatientID, DoctorName, AppointmentDate, Department, Status, BillAmount, PaymentMethod, HospitalBranch, FollowUpRequired) VALUES
(1, 1, 'Dr. Mehta', '2024-01-10', 'Cardiology', 'Completed', 5000.00, 'Cash', 'Delhi Main', 'FALSE'),
(2, 2, 'Dr. Singh', '2024-01-12', 'Orthopedics', 'Completed', 3000.00, 'Card', 'Mumbai Central', 'TRUE'),
(3, 3, 'Dr. Brown', '2024-01-15', 'Dermatology', 'Cancelled', 0.00, 'N/A', 'London North', 'FALSE'),
(4, 4, 'Dr. Lee', '2024-01-18', 'Neurology', 'Completed', 7000.00, 'Cash', 'Toronto West', 'TRUE'),
(5, 5, 'Dr. Mehta', '2024-01-20', 'Cardiology', 'No Show', 0.00, 'N/A', 'Delhi Main', 'FALSE'),
(6, 6, 'Dr. White', '2024-01-22', 'Pediatrics', 'Completed', 2500.00, 'Card', 'Sydney East', 'FALSE'),
(7, 7, 'Dr. Brown', '2024-01-25', 'Dermatology', 'Completed', 3200.00, 'Cash', 'London North', 'TRUE'),
(8, 8, 'Dr. Smith', '2024-01-28', 'Gastroenterology', 'Completed', 4000.00, 'Card', 'NY Downtown', 'FALSE'),
(9, 9, 'Dr. Mehta', '2024-02-01', 'Cardiology', 'Completed', 5100.00, 'Cash', 'Delhi Main', 'FALSE'),
(10, 10, 'Dr. Lee', '2024-02-04', 'Neurology', 'Completed', 7200.00, 'Card', 'Toronto West', 'TRUE'),
(11, 11, 'Dr. White', '2024-02-07', 'Pediatrics', 'Completed', 2600.00, 'Cash', 'Sydney East', 'FALSE'),
(12, 12, 'Dr. Mehta', '2024-02-10', 'Cardiology', 'Completed', 4900.00, 'Card', 'Delhi Main', 'FALSE'),
(13, 13, 'Dr. Brown', '2024-02-13', 'Dermatology', 'Completed', 3100.00, 'Cash', 'London North', 'TRUE'),
(14, 14, 'Dr. Mehta', '2024-02-16', 'Cardiology', 'Completed', 5200.00, 'Card', 'Delhi Main', 'FALSE'),
(15, 15, 'Dr. Smith', '2024-02-19', 'Gastroenterology', 'Completed', 4200.00, 'Cash', 'NY Downtown', 'TRUE'),
(16, 16, 'Dr. Lee', '2024-02-22', 'Neurology', 'Completed', 6900.00, 'Card', 'Toronto West', 'TRUE'),
(17, 17, 'Dr. White', '2024-02-25', 'Pediatrics', 'Completed', 2700.00, 'Cash', 'Sydney East', 'FALSE'),
(18, 18, 'Dr. Mehta', '2024-02-28', 'Cardiology', 'Completed', 5300.00, 'Card', 'Delhi Main', 'FALSE'),
(19, 19, 'Dr. Brown', '2024-03-03', 'Dermatology', 'Completed', 3300.00, 'Cash', 'London North', 'TRUE'),
(20, 20, 'Dr. Smith', '2024-03-06', 'Gastroenterology', 'Completed', 4100.00, 'Card', 'NY Downtown', 'FALSE'),
(21, 21, 'Dr. Mehta', '2024-03-09', 'Cardiology', 'Completed', 5400.00, 'Cash', 'Delhi Main', 'TRUE'),
(22, 22, 'Dr. Lee', '2024-03-12', 'Neurology', 'Completed', 7100.00, 'Card', 'Toronto West', 'FALSE'),
(23, 23, 'Dr. White', '2024-03-15', 'Pediatrics', 'Completed', 2800.00, 'Cash', 'Sydney East', 'TRUE'),
(24, 24, 'Dr. Brown', '2024-03-18', 'Dermatology', 'Completed', 3400.00, 'Card', 'London North', 'FALSE'),
(25, 25, 'Dr. Mehta', '2024-03-21', 'Cardiology', 'Completed', 5500.00, 'Cash', 'Delhi Main', 'TRUE');


SELECT * FROM Appointments

----SET OPERATORS ( UNION/UNION ALL,INTERSECT,EXCEPT )
--1. List all Unique cities where either Patients live or appointment have taken place

--UNION

SELECT City 
FROM Patients
UNION
SELECT HospitalBranch
FROM Appointments;

--UNION ALL

SELECT City 
FROM Patients
UNION ALL
SELECT HospitalBranch
FROM Appointments;

--INTERSECT

SELECT City 
FROM Patients
INTERSECT
SELECT HospitalBranch
FROM Appointments; --No common row present

--EXCEPT

SELECT City 
FROM Patients
EXCEPT --Give cities present in the first query (Patients)
SELECT HospitalBranch
FROM Appointments;

-----------------------------

--VIEWS--

--1. View for Active Insured Patients

CREATE VIEW Active_Insured_Patients
AS
SELECT PatientID,PatientName,City,InsuranceProvider 
FROM Patients
WHERE IsActive = 'TRUE' AND InsuranceProvider IS NOT NULL;

SELECT * FROM Active_Insured_Patients

--2. View for appointment needing follow-up

CREATE VIEW FOLLOW_UP_APPTS
AS
SELECT AppointmentID,PatientID,DoctorName,AppointmentDate,Department
FROM Appointments
WHERE FollowUpRequired = 'TRUE';

SELECT * FROM FOLLOW_UP_APPTS

--3. View for Recent High Bill Appointments

CREATE VIEW High_Bill_Appoint
AS
SELECT AppointmentID,AppointmentDate,BillAmount
FROM Appointments
WHERE BillAmount > 5000 AND
AppointmentDate > '2024-01-01';

SELECT * FROM High_Bill_Appoint
ORDER BY BillAmount DESC
-----------------------------------------
CREATE VIEW High_Bill
AS
SELECT AT.AppointmentID,AT.AppointmentDate,MAX(AT.BillAmount) AS MAX_AMOUNT,PT.IsActive
FROM Appointments AS AT
LEFT JOIN
Patients AS PT
ON AT.PatientID = PT.PatientID
WHERE IsActive = 'TRUE'
GROUP BY AppointmentID,AppointmentDate,PT.IsActive

SELECT MAX(MAX_AMOUNT) FROM High_Bill
SELECT * FROM High_Bill
--------------------------------

SELECT AT.AppointmentID,AT.AppointmentDate,MAX(AT.BillAmount) AS MAX_AMOUNT,PT.IsActive
FROM Appointments AS AT
LEFT JOIN
Patients AS PT
ON AT.PatientID = PT.PatientID
WHERE IsActive = 'TRUE'
GROUP BY AppointmentID,AppointmentDate,PT.IsActive
-------------------------
SELECT TOP 1 
    AT.AppointmentID, 
    AT.AppointmentDate, 
    AT.BillAmount AS MAX_AMOUNT, 
    PT.IsActive
FROM Appointments AS AT
LEFT JOIN Patients AS PT ON AT.PatientID = PT.PatientID
WHERE PT.IsActive = 'TRUE'
ORDER BY AT.BillAmount DESC;
-------------------------------
SELECT 
    AT.AppointmentID, 
    AT.AppointmentDate, 
    AT.BillAmount AS MAX_AMOUNT, 
    PT.IsActive
FROM Appointments AS AT
LEFT JOIN Patients AS PT ON AT.PatientID = PT.PatientID
WHERE PT.IsActive = 'TRUE'
  AND AT.BillAmount = (
    SELECT MAX(BillAmount) 
    FROM Appointments AS A
    LEFT JOIN Patients AS P ON A.PatientID = P.PatientID
    WHERE P.IsActive = 'TRUE'
);