CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Age INT,
    Email VARCHAR(100)
);

CREATE TABLE Grades (
    GradeID INT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Course VARCHAR(100),
    Grade CHAR(2),
StudentID INT FOREIGN KEY (StudentID) REFERENCES Students
);

SELECT * FROM Grades;
