show databases;
create database bankingdb;
use bankingdb;


create table customers(
customerid int primary key,
firstname varchar(50),
lastname varchar(50),
email varchar(100),
phone varchar(15),
accountcreationdate date);

describe customers;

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

ALTER TABLE Customers
ADD PRIMARY KEY (CustomerID);

ALTER TABLE Accounts
ADD CustomerID INT;

ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Customers
FOREIGN KEY (CustomerID)
REFERENCES Customers(CustomerID);

ALTER TABLE Customers
MODIFY FirstName VARCHAR(50) NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT uq_Email UNIQUE (Email);

alter table accounts add constraint foreign key (customerid) references customers(customerid);

select *from accounts;

alter table accounts add branchid int;

alter table transactions add accountid int;

alter table loans add customerid int;


alter table accounts add constraint foreign key (branchid) references branches(branchid);

alter table branches add primary key (branchid);

alter table branches modify branchid int primary key;

describe branches;

select *from transactions;

alter table transactions modify accountid int primary key;

alter table transactions drop column accountid;

alter table transactions add constraint foreign key(accountid) references accounts(accountid);

describe accounts ;

alter table accounts modify accountid int primary key;

select*from loans;

alter table loans modify customerid int primary key;

alter table loans add constraint foreign key (customerid) references customers(customerid);


describe customers;

select * from loans; 

describe loans;
select *from customers;
INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(101,'Rahul','Sharma','rahul@gmail.com','9876543210','1998-04-15');

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(102,'priya','patil','priya@gmail.com','9738495357','1983-08-20');

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(103,'samrudddhi','hole','samruddhi@gmail.com','8530278349','2001-04-23');

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(104,'rohan','jadhv','rohan@gmail.com','7249834785','2003-06-26');

INSERT INTO Customers
(CustomerID, FirstName, LastName, Email, Phone, DateOfBirth)
VALUES
(105,'sakshi','raut','sakshi@gmail.com','2749835701','2012-01-06');

select *from Customers;

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(201,101,'Savings',25000);

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(202,102,'current',35000);

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(203,103,'student',15000);

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(204,104,'business',85000);

INSERT INTO Accounts
(AccountID, CustomerID, AccountType, Balance)
VALUES
(205,105,'joint',95000);

select *from Accounts;

INSERT INTO Transactions
(TransactionID, AccountID, TransactionType, Amount, TransactionDate)
VALUES
(1, 201, 'Deposit', 5000.00, '2026-12-01');

INSERT INTO Transactions
(TransactionID, AccountID, TransactionType, Amount, TransactionDate)
VALUES
(2, 202, 'Withdrawal', 2000.00, '2026-12-02');

INSERT INTO Transactions
(TransactionID, AccountID, TransactionType, Amount, TransactionDate)
VALUES
(3, 203, 'Transfer', 7500.00, '2026-12-03');

INSERT INTO Transactions
(TransactionID, AccountID, TransactionType, Amount, TransactionDate)
VALUES
(4, 204, 'Deposit', 5700.00, '2026-12-04');

INSERT INTO Transactions
(TransactionID, AccountID, TransactionType, Amount, TransactionDate)
VALUES
(5, 205, 'Withdrawal', 7000.00, '2026-12-05');

select *from Transactions;

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(1, 'Main Branch', 'FC Road, Pune', '9876543210');

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(2, 'katraj Branch', 'katraj, Pune', '4738690238');

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(3, 'pcmc Branch', 'pcmc, Pune', '9876543210');

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(4, 'sinhgad Branch', 'sinhgad, Pune', '4728934758');

INSERT INTO Branches
(BranchID, BranchName, BranchAddress, BranchPhone)
VALUES
(5, 'dhayri Branch', 'dhayri, Pune', '9876543210');

select *from Branches;

INSERT INTO Loans
(LoanID, LoanAmount, InterestRate, StartDate, EndDate,customerid)
VALUES
(1, 50000, 8.5, '2026-01-01', '2031-01-01',101),
(2, 300000, 7.5, '2026-02-15','2030-02-15',102),
(3, 750000, 9.0, '2026-03-01','2036-03-01',103),
(4, 200000, 8.0, '2026-03-14', '2030-04-19',104),
(5, 400000, 9.5, '2026-11-08', '2036-05-01',105);


select * from loans;

SET SQL_SAFE_UPDATES=0;

UPDATE Customers
SET Phone='9999999999'
WHERE CustomerID=101;

SELECT * FROM Customers;

UPDATE Customers
SET Email='rahul.sharma@gmail.com'
WHERE CustomerID=101;

SELECT * FROM Customers;

update accounts
set balance=3000
where customerid=101;

select *from accounts;

DELETE FROM Transactions
WHERE TransactionID = 2;

SELECT * FROM Transactions;

DELETE FROM Accounts
WHERE AccountID = 202;

SELECT * FROM Accounts;

delete from transactions
where transactionid=1;

delete from accounts
where accountid=202;

select *from transactions;

select *from accounts;


