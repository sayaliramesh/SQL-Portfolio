--SQL BASICS - ASSIGNMENT

DROP TABLE IF EXISTS STUDIES
CREATE TABLE STUDIES
(NAME varchar(20),
INSTITUTE varchar(20),
COURSE varchar(20),
COURSE_FEE int)
SELECT* FROM STUDIES
INSERT INTO STUDIES
VALUES('ANAND','SABHARI','PGDCA',4500),
 ('ALTAF','COIT','DCA',7200),
 ('JULIANA','BDPS','MCA',22000),
 ('KAMALA','PRAGATHI','DCA',5000),
 ('MARY','SABHARI','PGDCA ',4500),
 ('NELSON','PRAGATHI','DAP',6200),
 ('PATRICK','PRAGATHI','DCAP',5200),
 ('QADIR','APPLE','HDCA',14000),
 ('RAMESH','SABHARI','PGDCA',4500),
 ('REBECCA','BRILLIANT','DCAP',11000),
 ('REMITHA','BDPS','DCS',6000),
 ('REVATHI','SABHARI','DAP',5000),
 ('VIJAYA','BDPS','DCA',48000)

 -----------------------------------------------------------------------------------------
CREATE TABLE SOFTWARE 
(NAME varchar(20),
TITLE varchar(20),
DEVELOPIN varchar(20),
SCOST decimal(10,2),
DCOST int,
SOLD int)

INSERT INTO SOFTWARE
VALUES
('MARY','README','CPP',300,1200,84),
('ANAND','PARACHUTES','BASIC',399.95,6000,43),
('ANAND','VIDEO TITLING','PASCAL',7500,16000,9),
('JULIANA','INVENTORY','COBOL',3000,3500,0),
('KAMALA','PAYROLL PKG.','DBASE',9000,20000,7),
('MARY','FINANCIAL ACCT.','ORACLE',18000,85000,4),
('MARY','CODE GENERATOR','C',4500,20000,23),
('PATTRICK','README','CPP',300,1200,84),
('QADIR','BOMBS AWAY','ASSEMBLY',750,3000,11),
('QADIR','VACCINES','C',1900,3100,21),
('RAMESH','HOTEL MGMT.','DBASE',13000,35000,4),
('RAMESH','DEAD LEE','PASCAL',599.95,4500,73),
('REMITHA','PC UTILITIES','C',725,5000,51),
('REMITHA','TSR HELP PKG.','ASSEMBLY',2500,6000,7),
('REVATHI','HOSPITAL MGMT.','PASCAL',1100,75000,2),
('VIJAYA','TSR EDITOR','C',900,700,6)
SELECT * FROM SOFTWARE
----------------------------------------------------------------------------------------
CREATE TABLE PROGRAMMER 
(NAME varchar(20),
DOB date, 
DOJ date, 
GENDER varchar(2), 
PROF1 varchar(20), 
PROF2 varchar(20), 
SALARY int)
INSERT INTO PROGRAMMER 
VALUES
('ANAND','1966-04-12','1992-04-21','M','PASCAL','BASIC',3200),  
('ALTAF','1964-06-02','1990-11-13','M','CLIPPER','COBOL',2800),     
('JULIANA','1960-01-29','1990-04-21','F','COBOL','DBASE',3000), 
('KAMALA','1968-08-23','1992-01-02','F','C','DBASE',2900), 
('MARY','1970-06-24','1991-05-01','F','CPP','ORACLE',4500), 
('NELSON','1985-09-11','1989-08-11','M','COBOL','DBASE',2500), 
('PATTRICK','1965-11-10','1990-04-21','M','PASCAL','CLIPPER',2800),  
('QADIR','1965-06-23','1991-04-21','M','ASSEMBLY','C',3000), 
('RAMESH','1967-03-05','1991-08-22','M','PASCAL','DBASE',3200),  
('REBECCA','1967-01-01','1990-12-01','F','BASIC','COBOL',2500), 
('REMITHA','1970-04-08','1993-04-20','F','C','ASSEMBLY',3600), 
('REVATHI','1969-02-12','1992-01-02','F','PASCAL','BASIC',3700), 
('VIJAYA','1965-04-14','1992-05-02','F','FOXPRO','C',3500)
SELECT * FROM PROGRAMMER
-------------------------------------------------------------------------------------------------------------------

--1. Find out the selling cost AVG for packages developed in Pascal.
Select avg(SCOST) AS 'Avg Cost'from SOFTWARE where DEVELOPIN Like 'PASCAL'

--2. Display Names, Ages of all Programmers.
Select Name As Name,year(getdate())-year(DOB) As Age from PROGRAMMER

--3. Display the Names of those who have done the DAP Course.
Select Name, COURSE from STUDIES where COURSE='DAP'

--4. Display the Names and Date of Births of all Programmers Born in January.
Select Name,DOB,DATENAME(Month,DOB) AS Month from PROGRAMMER where DATENAME(Month,DOB)='JANUARY'

--5. Display the Details of the Software Developed by Ramesh.
Select * from SOFTWARE where Name='Ramesh'

--6. Display the Details of Packages for which Development Cost have been recovered.
Select* from SOFTWARE where (SOLD*SCOST)>DCOST

--7. Display the details of the Programmers Knowing C.
Select*from PROGRAMMER where PROF1='C' and PROF2='C'

--8. What are the Languages studied by Male Programmers?
Select Distinct PROF1 as 'Langauge' From Programmer where GENDER='M'
UNION 
Select Distinct PROF2 as 'Langauge' From Programmer where GENDER='M'

--9. Display the details of the Programmers who joined before 1990.
Select* from PROGRAMMER where year(DOB)<1990

--10. Who are the authors of the Packages, which have recovered more than double the
    --Development cost?
Select Name from SOFTWARE where SOLD*SCOST>2*DCOST
----------------------------------------------------------------------------------------------------------------------------








SELECT* FROM STUDIES
SELECT * FROM SOFTWARE
SELECT * FROM PROGRAMMER
