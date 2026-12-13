drop database bankingdb;
CREATE DATABASE BANKINGDB;
USE BANKINGDB;

CREATE TABLE Customers
(
    CustomerID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);
DROP TABLE CUSTOMERS;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    AccountCreationDate DATE
);

CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);

CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

CREATE TABLE Branches (
    BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

CREATE TABLE AccountBranches ( 
		AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

ALTER TABLE Customers
ADD DateOfBirth DATE;

ALTER TABLE Customers
MODIFY Phone VARCHAR(20);

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

DROP TABLE AccountBranches;

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD BranchID INT; 


ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

ALTER TABLE Branches
add constraint PK_Branches
primary key (BranchID);
ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts
FOREIGN KEY (BranchID) REFERENCES Branches(BranchID);

ALTER TABLE CUSTOMERS
DROP COLUMN AccountCreationDate;

DESCRIBE CUSTOMERS;
DESCRIBE TRANSACTIONS;

ALTER TABLE TRANSACTIONS
ADD COLUMN ACCOUNTID INT;

ALTER TABLE ACCOUNTS
ADD constraint PK_ACCOUNTS
PRIMARY KEY (ACCOUNTID);
ALTER TABLE TRANSACTIONS
ADD constraint FK_TRANSACTIONS
foreign key (ACCOUNTID) references ACCOUNTS(ACCOUNTID);

DESCRIBE CUSTOMERS;
DESCRIBE LOANS;

ALTER TABLE LOANS
ADD COLUMN CUSTOMERID INT;

ALTER TABLE LOANS
ADD constraint PK_LOANS
PRIMARY key (LOANID);
ALTER TABLE LOANS
ADD constraint FK_LOANS
foreign key (CUSTOMERID) references CUSTOMERS(CUSTOMERID);

describe customers;
INSERT INTO Customers (CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
    (101, 'THIRUMALAIKUMAR', 'PARVATHI', 'KUMAR@GMAIL.COM', '7654321990', '1973-07-24'),
    (102, 'ISHU', 'KUMAR', 'ISHU@GMAIL.COM', '9878787943', '2005-07-18'),
    (103, 'BAGAVATHI', 'NAGAJAJAN', 'BAGAVATHI@GMAIL.COM', '9789784935', '2003-04-23'),
    (104, 'SUDHA', 'ESAKKIMUTHU', 'SUDHA@GMAIL.COM', '7583495934', '2000-05-23'),
    (105, 'SHENBAGAVALLI', 'KUMAR', 'SHENBAGAVALLI@GMAIL.COM', '8947938329', '1981-07-29');

INSERT INTO Accounts (AccountID, CustomerID, AccountType, Balance)
VALUES (201, 101, 'Savings', 25000);

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
    (202, 102, 'Current', 40000),
    (203, 103, 'Savings', 50000),
    (204, 104, 'Savings', 35000),
    (205, 105, 'Current', 45000),
    (206, 101, 'Savings', 30000);

select * from customers;
select * from accounts;

SET SQL_SAFE_UPDATES=0;

UPDATE CUSTOMERS
SET Phone='9999999999'
WHERE CustomerID=101;

SELECT * FROM CUSTOMERS
WHERE CUSTOMERID=101;

UPDATE Customers
SET Email='KUMAR1973@GMAI.COM'
WHERE CustomerID=101;

SELECT * FROM Customers
WHERE CustomerID = 101;

UPDATE ACCOUNTS
SET BALANCE='30000.00'
WHERE ACCOUNTID=201;

SELECT * FROM ACCOUNTS;

DELETE FROM Transactions
WHERE TransactionID = 302;
SELECT * FROM Transactions;
DESCRIBE TRANSACTIONS;

INSERT INTO TRANSACTIONS(TRANSACTIONID,TRANSACTIONDATE,AMOUNT,TRANSACTIONTYPE,ACCOUNTID)
VALUES(301,'2020-12-10',8000.00,'Online',201);

INSERT INTO TRANSACTIONS(TRANSACTIONID,TRANSACTIONDATE,AMOUNT,TRANSACTIONTYPE,ACCOUNTID)
VALUES(302,'2020-12-12',60000.00,'Cash',202),
(303,'2019-10-11',80000.00,'Online',203),
(304,'2021-11-10',9000.00,'Savings',204),
(305,'2022-11-11',7000.00,'Online',205),
(306,'2023-09-04',50000.00,'Cash',206);

use bankingdb;
show tables;
describe accounts;
select * from loans;
SELECT * FROM TRANSACTIONS;
describe loans;
describe customers;
select * from customers;
select * from branches;
select * from accounts;
describe branches;

insert into Branches(BranchID,BranchName,BranchAddress,BranchPhone)
values(1,'Chennai','AnnaNagar','8089089000'),
(2,'Mumbai','Andheri','7808090909'),
(3,'Gudiyattam','ThangamNagar','9090900909'),
(4,'Vellore','Bagayam','7090908080'),
(5,'Bangalore','Whitefield','8273928309'),
(6,'Anaicut','Thangal','7879890909');
SELECT * FROM LOANS;
INSERT INTO LOANS(LoanID,LoanAmount,InterestRate,StartDate,EndDate,CUSTOMERID)
VALUES(10,'500000.00','0.2','2023-08-12','2024-07-11',101);

INSERT INTO LOANS(LoanID,LoanAmount,InterestRate,StartDate,EndDate,CUSTOMERID)
VALUES(20,'300000.00','0.4','2023-09-12','2024-08-11',101),
(30,'450000.00','0.6','2024-01-10','2025-01-09',102),
(40,'350000.00','0.7','2024-02-19','2025-01-18',103),
(50,'200000.00','0.9','2023-12-09','2022-11-08',104),
(60,'60000.00','0.5','2023-11-10','2023-10-09',105);

SELECT * FROM LOANS;

SELECT FirstName, LastName, Email, Phone
FROM Customers;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings';

SELECT *
FROM Accounts
WHERE Balance > 25000;

SELECT *
FROM Transactions
WHERE Amount BETWEEN 5000 AND 20000;

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,103);

SELECT *
FROM Customers
WHERE FirstName LIKE 'T%';

SELECT * FROM ACCOUNTS;
SELECT * FROM ACCOUNTS
WHERE BALANCE<50000;

SELECT * FROM TRANSACTIONS
WHERE AMOUNT BETWEEN 8000 AND 90000;

SELECT * FROM CUSTOMERS
WHERE CUSTOMERID IN (101,103);

SELECT * FROM CUSTOMERS
WHERE LASTNAME LIKE 'R%';

SELECT *
FROM Customers
ORDER BY FirstName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT DISTINCT AccountType
FROM Accounts;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 2;

SELECT * FROM CUSTOMERS
ORDER BY LASTNAME ASC;

SELECT * FROM TRANSACTIONS
ORDER BY AMOUNT DESC
LIMIT 5;

SELECT distinct TRANSACTIONTYPE
FROM TRANSACTIONS;

SELECT * 
FROM TRANSACTIONS
LIMIT 4
OFFSET 2;

SELECT *
FROM Customers
WHERE Phone IS NULL;

SELECT *
FROM Customers
WHERE Email IS NOT NULL;

SELECT * FROM LOANS
WHERE LOANAMOUNT IS NULL;

SELECT * FROM LOANS
WHERE LOANID IS NOT NULL;

SELECT AccountID,
       Balance,
       CASE
           WHEN Balance >= 50000 THEN 'Premium Account'
           WHEN Balance >= 25000 THEN 'Standard Account'
           ELSE 'Basic Account'
       END AS AccountCategory
FROM Accounts;

SELECT * FROM TRANSACTIONS;
SELECT TRANSACTIONID, AMOUNT,
CASE 
WHEN AMOUNT>= 50000 THEN 'HIGH TRANSACTION'
WHEN AMOUNT>= 15000 THEN 'MEDIUM TRANSACTION'
WHEN AMOUNT>= 5000 THEN 'LOW TRANSACTION'
ELSE 'NO TRANSACTION'
END AS TRANS_CATGY
FROM TRANSACTIONS;

SELECT AccountID,
       Balance,
       RANK() OVER (ORDER BY Balance DESC) AS BalanceRank
FROM Accounts;

SELECT TransactionID,
       Amount,
       SUM(Amount) OVER (ORDER BY TransactionDate) AS RunningTotal
FROM Transactions;

SELECT TransactionID,
       Amount,
       AVG(Amount) OVER () AS AverageTransaction
FROM Transactions;

SELECT ACCOUNTID,CUSTOMERID,BALANCE,
RANK() OVER(ORDER BY BALANCE DESC) AS AC_RANK
FROM ACCOUNTS;

SELECT ACCOUNTID, BALANCE, SUM(BALANCE) OVER () AS RUNNINGTOTAL
FROM ACCOUNTS; 

SELECT ACCOUNTID, BALANCE, MAX(BALANCE) OVER () AS MAX_BALANCE
FROM ACCOUNTS;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%';

SELECT *
FROM Customers
WHERE Email LIKE '%gmail%';

SELECT *
FROM Customers
WHERE LastName LIKE '%U';

SELECT * FROM CUSTOMERS 
WHERE FIRSTNAME LIKE "B%";

SELECT * FROM CUSTOMERS
WHERE EMAIL LIKE "%@GMAIL.COM%";

SELECT * FROM CUSTOMERS
WhERE LASTNAME LIKE "%mar";

select * from customers
where phone like "%29";

SELECT *
FROM Accounts
WHERE AccountType IN ('Savings', 'Current');

SELECT *
FROM Transactions
WHERE TransactionType IN ('Online', 'Cash');

SELECT *
FROM Customers
WHERE CustomerID IN (101,102,105);

select accountid,accounttype
from accounts
where accounttype in ('Savings','current');

select transactionid, transactiontype
from transactions
where transactiontype in ('Online','Savings');

select customerid, firstname
from customers
where customerid in (101,105);

select accountid,accounttype
from accounts
where accountid in (201,204,203);

SELECT *
FROM Customers
ORDER BY LastName ASC;

SELECT *
FROM Accounts
ORDER BY Balance DESC;

SELECT *
FROM Transactions
ORDER BY TransactionDate DESC;

select * from customers
order by Firstname desc;

select * from accounts
order by accounttype asc;

select * from transactions
order by amount desc;

select * from customers
order by DateofBirth asc;

SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

SELECT *
FROM Customers
LIMIT 3;

SELECT *
FROM Transactions
LIMIT 5 OFFSET 3;

select * from transactions
order by amount desc
limit 3;

select * from customers
limit 4;

select * from accounts
limit 3
offset 2;

select * from transactions
order by transactionid desc
limit 5;

SELECT *
FROM Accounts
WHERE AccountType = 'Savings'
ORDER BY Balance DESC;

SELECT *
FROM Customers
WHERE FirstName LIKE 'S%'
LIMIT 5;

SELECT *
FROM Transactions
WHERE TransactionType IN ('Savings','Online')
ORDER BY TransactionDate DESC;

select * from customers;

SELECT
FirstName,
UPPER(FirstName) AS UpperCaseName
FROM customers;

SELECT
FirstName,
LOWER(FirstName) AS LowerCaseName
FROM customers;

SELECT
FirstName,
LENGTH(FirstName) AS NameLength
FROM customers;

SELECT
FirstName,
LEFT(FirstName,3) AS Initials
FROM customers;

SELECT
CONCAT(FirstName,' - ',LastName) AS FullName
FROM customers;

SELECT ROUND(1256.75) AS Rounded_Value;
	
SELECT CEIL(1256.25) AS Ceiling_Value;
	
SELECT CEIL(1256.25) AS Ceiling_Value;
	
SELECT ABS(-2500) AS Absolute_Value;

SELECT MOD(25,4) AS Remainder;
SELECT CURDATE();
SELECT NOW();

SELECT
CustomerID,
YEAR(DateOfBirth) AS BirthYear
FROM customers;

SELECT
CustomerID,
MONTH(DateOfBirth) AS BirthMonth
FROM customers;

SELECT
CustomerID,
DATEDIFF(CURDATE(),DateOfBirth) AS Days
FROM customers;

SELECT
    FirstName,
    DateOfBirth,
    IF(YEAR(DateOfBirth) <= 1995,
       'Adult',
       'Young') AS Category
FROM Customers;

SELECT
    FirstName,
    IFNULL(Phone, 'Not Available') AS PhoneNumber
FROM Customers;

SELECT GREATEST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS LatestBirthDate;

SELECT LEAST(
'2000-09-20',
'1995-06-18',
'1997-09-12',
'1993-11-25'
) AS EarliestBirthDate;

SELECT
    FirstName,
    NULLIF(FirstName,'Priya') AS Result
FROM Customers;

SELECT SUM(Balance) as total_balance
FROM Accounts;

SELECT AVG(Balance) AS average_balance
FROM Accounts;

SELECT MAX(Balance) AS highest_balance
FROM Accounts;

SELECT MIN(Balance) AS lowest_balance
FROM Accounts;

SELECT COUNT(*) AS total_accounts
FROM Accounts;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

SELECT 
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType
HAVING SUM(Balance) > 25000;

Select
    LoanID,
    CustomerID, LoanAmount, RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS LoanRank
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    DENSE_RANK() OVER(
        ORDER BY LoanAmount DESC
    ) AS DenseRank
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        ORDER BY LoanAmount DESC
    ) AS RowNumber
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    ROW_NUMBER() OVER(
        PARTITION BY CustomerID
        ORDER BY LoanAmount DESC
    ) AS RowNum
FROM Loans;

SELECT
    LoanID, CustomerID,LoanAmount,
    SUM(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS RunningTotal
FROM Loans;

SELECT
    LoanID,
    CustomerID,
    LoanAmount,
    LAG(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS PreviousLoanAmount
FROM Loans;

SELECT
    LoanID, CustomerID, LoanAmount,
    LEAD(LoanAmount) OVER(
        ORDER BY LoanAmount DESC
    ) AS NextLoanAmount
FROM Loans;