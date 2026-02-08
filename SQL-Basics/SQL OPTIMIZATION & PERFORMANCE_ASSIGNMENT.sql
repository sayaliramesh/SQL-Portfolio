--SQL - Optimization And Performance -> Assignment

SELECT * FROM STUDIES
SELECT * FROM PROGRAMMER
SELECT * FROM SOFTWARE

--1. Display the names of the highest paid programmers for each Language.
WITH CTE AS(Select Distinct Name, SALARY, PROF1 AS PROF from PROGRAMMER 
UNION Select Distinct Name, SALARY, PROF2 AS PROF from PROGRAMMER)
Select p1.Name, p1.PROF, p1.SALARY from CTE p1 LEFT JOIN CTE p2 
ON p1.PROF = p2.PROF AND p1.SALARY < p2.SALARY where p2.Name IS NULL

--2. Display the details of those who are drawing the same salary.
Select Name,SALARY from PROGRAMMER where SALARY= any(Select SALARY from PROGRAMMER p 
Group by SALARY having SALARY=p.SALARY and count(*)>1)

--3. Who are the programmers who joined on the same day?
select p1.Name,p1.DOJ from PROGRAMMER p1,PROGRAMMER P2 where p1.DOJ=p2.DOJ and p1.name<>p2.name

--4. Who are the programmers who have the same Prof2?
Select Name from PROGRAMMER where PROF2= any(Select PROF2 from PROGRAMMER
Group by PROF2 having count(*) >1)

--5. How many packages were developed by the person who developed the cheapest package,
    --where did he/she study?
Select count(*) from PROGRAMMER p,SOFTWARE s where s.name=p.name 
Group by DEVELOPIN having min(DCOST)=(select min(DCOST)from SOFTWARE)
