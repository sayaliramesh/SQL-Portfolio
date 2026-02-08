--SQL NEW ASSIGNMENT ->
drop table if exists EmployeeTable
CREATE TABLE EmployeeTable
(
Employee_id INT,First_name VARCHAR(20),Last_name VARCHAR(20),
Salary INT,Joning_date DATETIME,Department VARCHAR(20)
)
INSERT INTO EmployeeTable
VALUES
(1,'Anika','Arora',100000,'2020-02-14 9:00:00','HR'),
(2,'Veena','Verma',80000,'2011-06-15 9:00:00','Admin'),
(3,'Vishal','Singhal',300000,'2020-02-16 9:00:00','HR'),
(4,'Sushant','Singh',500000,'2020-02-17 9:00:00','Admin'),
(5,'Bhupal','Bhati',500000,'2011-06-18 9:00:00','Admin'),
(6,'Dheeraj','Diwan',200000,'2011-06-19 9:00:00','Account'),
(7,'Karan','Kumar',75000,'2020-01-14 9:00:00','Account'),
(8,'Chandrika','Chauhan',90000,'2011-04-15 9:00:00','Admin')

SELECT * FROM EmployeeTable
---------------------------------------------------------------------------------------------------------

CREATE TABLE [Employee Bonus Table]
(
Employee_ref_id INT, Bonus_Amount INT, Bonus_Date DATETIME
)
INSERT INTO [Employee Bonus Table]
VALUES
(1,5000,'2020-02-16'),
(2,3000,'2011-06-16'),
(3,4000,'2020-02-16'),
(1,4500,'2020-02-16'),
(2,3500,'2011-06-16')
 SELECT * FROM [Employee Bonus Table]
 ----------------------------------------------------------------------------------------------------------

 CREATE TABLE "Employee Title Table"
 (Employee_ref_id INT,Employee_title VARCHAR(20),Affective_Date DATETIME)
 INSERT INTO "Employee Title Table"
 VALUES
 (1,'Manager','2016-02-20'),
 (2,'Executive','2016-06-11'),
 (8,'Executive','2016-06-11'),
 (5,'Manager','2016-06-11'),
 (4,'Asst. Manager','2016-06-11'),
 (7,'Executive','2016-06-11'),
 (6,'Lead','2016-06-11'),
 (3,'Lead','2016-06-11')
 SELECT * FROM "Employee Title Table"
 ------------------------------------------------------------------------------------------
  

 SELECT * FROM EmployeeTable
 SELECT * FROM [Employee Bonus Table]
 SELECT * FROM "Employee Title Table"

--Tasks To Be Performed:-

--1 Display the “FIRST_NAME” from Employee table using the alias name
--as Employee_name.
SELECT First_name AS Employee_name FROM EmployeeTable

--2 Display “LAST_NAME” from Employee table in upper case.
SELECT UPPER(Last_name) AS LAST_NAME from EmployeeTable

--3 Display unique values of DEPARTMENT from EMPLOYEE table.
SELECT  DISTINCT(Department) AS DEPARTMENT FROM EmployeeTable

--4 Display the first three characters of LAST_NAME from EMPLOYEE table.
SELECT * FROM EmployeeTable WHERE Last_name like 

--5 Display the unique values of DEPARTMENT from EMPLOYEE table and
--prints its length.
SELECT distinct( len(Department)),Department from EmployeeTable group by Department;

--6 Display the FIRST_NAME and LAST_NAME from EMPLOYEE table into a
--single column AS FULL_NAME,a space char should separate them.
SELECT CONCAT(First_name,' ',Last_name) AS FULL_NAME FROM EmployeeTable

--7 DISPLAY all EMPLOYEE details from the employee table
--order by FIRST_NAME Ascending.
SELECT * FROM EmployeeTable Order by First_name ASC

--8. Display all EMPLOYEE details order by FIRST_NAME Ascending and
--DEPARTMENT Descending.
SELECT * FROM EmployeeTable ORDER BY First_name ASC , Department DESC

--9 Display details for EMPLOYEE with the first name as “VEENA” and
--“KARAN” from EMPLOYEE table.
SELECT * FROM EmployeeTable where First_name ='Veena' OR First_name = 'Karan'

--10 Display details of EMPLOYEE with DEPARTMENT name as “Admin”.
SELECT * FROM EmployeeTable where Department = 'Admin'

--11 DISPLAY details of the EMPLOYEES whose FIRST_NAME contains ‘V’.
SELECT * FROM EmployeeTable where First_name like '%V%'

--12 DISPLAY details of the EMPLOYEES whose SALARY lies between 100000 and 500000.
SELECT * FROM EmployeeTable where Salary between 100000 and 500000

--13 Display details of the employees who have joined in Feb-2020.
select * from EmployeeTable where Month(Joning_date)=02 and Year(Joning_date)=2020;
 
--14 Display employee names with salaries >= 50000 and <= 100000.
SELECT * FROM EmployeeTable where Salary>=50000 and Salary<=100000

--15 Display the number of Employees for each department in the descending order.
SELECT Department, COUNT(Department) AS "No. Of Employees" FROM EmployeeTable GROUP BY Department 

--16 DISPLAY details of the EMPLOYEES who are also Managers.
SELECT * FROM "Employee Title Table" where Employee_title = 'Manager'

--17 DISPLAY duplicate records having matching data in some fields of a table.
SELECT Employee_id, Salary, COUNT(*)
FROM EmployeeTable
GROUP BY Employee_id, Salary
HAVING COUNT(*) > 1

--18 Display only odd rows from a table.
SELECT * FROM EmployeeTable WHERE  Employee_id % 2 <> 0


--19 Clone a new table from EMPLOYEE table.
create table employee_clone like EmployeeTable;
insert into employee_clone select * from EmployeeTable;
select * from employee_clone;

--20 DISPLAY the TOP 2 highest salary from a table.
SELECT MAX(Salary) FROM EmployeeTable 
WHERE Salary < (SELECT MAX(Salary) FROM EmployeeTable)

--21.DISPLAY the list of employees with the same salary.
SELECT * FROM EmployeeTable
WHERE salary IN (SELECT Salary FROM EmployeeTable e 
WHERE EmployeeTable.Employee_id <> e.Employee_id)


--22 Display the second highest salary from a table.
SELECT MAX(Salary) FROM EmployeeTable 
WHERE Salary < (SELECT MAX(Salary) FROM EmployeeTable)

--23 Display the first 50% records from a table.
SELECT TOP 50 PERCENT Row_Number() over (order by Employee_id) ,* 
FROM EmployeeTable

--24. Display the departments that have less than 4 people in it.
 SELECT Department FROM EmployeeTable GROUP BY Department 
 HAVING COUNT(*) < 4

--25. Display all departments along with the number of people in there.
SELECT Department, COUNT(Department) AS "No. Of Employees" 
FROM EmployeeTable Group by Department


--26 Display the name of employees having the highest salary in
--each department.
 select First_name, Salary, Department from EmployeeTable 
 where Salary in (select max (Salary) 
 from EmployeeTable group by Department)

--27 Display the names of employees who earn the highest salary. 
select First_name from EmployeeTable where Salary= (select max (Salary) from EmployeeTable)

--28 Diplay the average salaries for each department.
SELECT AVG(Salary) AS AVG_SALARY,Department FROM EmployeeTable
GROUP BY Department

--29 display the name of the employee who has got maximum bonus
SELECT First_name, Bonus_Amount
 From EmployeeTable E
 INNER JOIN [Employee Bonus Table] T
 ON  E.Employee_id = T.Employee_ref_id

 --30 Display the first name and title of all the employees
 SELECT First_name, Employee_title
 From EmployeeTable E
 INNER JOIN [Employee Title Table] T
 ON  E.Employee_id = T.Employee_ref_id


 SELECT * FROM EmployeeTable
 SELECT * FROM [Employee Bonus Table]
 SELECT * FROM "Employee Title Table"
