CREATE TABLE PERSONS
( 
PERSON_ID INT PRIMARY KEY,
FIRST_NAME CHAR(30) NOT NULL,
LAST_NAME CHAR(30),
AGE INT
);

-----------------------------------------------------------
SELECT * FROM PERSONS

-----------------------------------------------------------

CREATE TABLE ORDERS
(
ORDER_ID INT PRIMARY KEY,
ORDER_NUMBER INT NOT NULL,
PERSON_ID INT FOREIGN KEY REFERENCES PERSONS
);

SELECT * FROM PERSONS