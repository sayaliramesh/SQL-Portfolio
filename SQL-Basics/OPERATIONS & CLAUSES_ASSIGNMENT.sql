--Operators & Clauses – Assignment

--1) What is the Highest Number of copies sold by a Package?
SELECT MAX(SOLD) AS "Highest No. of copies Sold" FROM SOFTWARE

--2) Display lowest course Fee.
SELECT MIN(COURSE_FEE) AS "Lowest Course Fee" FROM STUDIES

--3) How old is the Oldest Male Programmer.
SELECT MAX(year(getdate())-year(DOB)) AS "Age of Oldest Male Programmer" FROM PROGRAMMER

--4) What is the AVG age of Female Programmers?
Select avg(year(getdate())-year(DOB)) As Age from PROGRAMMER where GENDER='F' 

--5) Calculate the Experience in Years for each Programmer and Display with
     --their names in Descending order.
Select Name As Name,year(getdate())-year(DOJ)As'Experience' from PROGRAMMER Order by Name Desc

--6) How many programmers have done the PGDCA Course?
select count(NAME) as " programmers have done the PGDCA Course" FROM STUDIES where COURSE ='PGDCA'

--7) How much revenue has been earned thru sales of Packages Developed in C.
Select Sum(SOLD*SCOST) As Revenue from SOFTWARE where  DEVELOPIN ='C'

--8) How many Programmers Studied at Sabhari?
Select Count(Name) As'No. of Programmers' from STUDIES where INSTITUTE='Sabhari'

--9) How many Packages Developed in DBASE?
Select Count(Name) As 'Packages Developed' from SOFTWARE where DEVELOPIN = 'DBASE'

--10) How many programmers studied in Pragathi?
Select Count(Name) As'No. of Programmers' from STUDIES where INSTITUTE='Pragathi'

--11) How many Programmers Paid 5000 to 10000 for their course?
Select Count(Name) As 'No. of Programmers' from STUDIES where COURSE_FEE >=5000 and COURSE_FEE<=10000

--12) How many Programmers know either COBOL or PASCAL?
Select * from PROGRAMMER where PROF1 in ('COBOL','PASCAL') and PROF2 in('COBOL','PASCAL')

--13) How many Female Programmers are there?
Select Count(Name) as "Female Programmers"  From PROGRAMMER where GENDER='F'

--14) What is the AVG Salary?
Select Avg(SALARY)'Average Salary' from PROGRAMMER

--15) How many people draw salary 2000 to 4000?
Select Count(Name) As 'No. of Programmers' from PROGRAMMER where SALARY >=2000 and SALARY<=4000
 
--16) Display the sales cost of the packages Developed by each Programmer Language wise
Select Name,sum(DCOST*SOLD) AS Total_Cost from SOFTWARE Group by Name

--17) Display the details of the software developed by the male students of Sabhari.
Select s.*from PROGRAMMER p,SOFTWARE s,STUDIES st 
where p.Name=s.Name and s.Name=st.Name 
and GENDER='M' and INSTITUTE ='Sabhari'

--18) Who is the oldest Female Programmer who joined in 1992?
Select Name from PROGRAMMER where DOJ=(Select min(DOJ) from PROGRAMMER 
where year(DOJ) like'1992' and GENDER='F')

--19) Who is the youngest male Programmer born in 1965?
Select Name from PROGRAMMER where DOB=(Select max(DOB) from PROGRAMMER 
where year(DOB) like'1965' and GENDER='M')

--20) Which Package has the lowest selling cost?
Select DEVELOPIN,SCOST from SOFTWARE 
where SCOST=(Select min(SCOST) from SOFTWARE)

--21) Which Female Programmer earning more than 3000 does not know C, C++,ORACLE or DBASE?
Select * From PROGRAMMER where GENDER='F'and Salary>=3000 and PROF1 not in ('C','CPP','ORACLE','DBASE') or PROF2 not in('C','CPP','ORACLE','DBASE') 

 --22) Who is the Youngest Programmer knowing DBASE?
 Select year(getdate())-year(DOB) AS Age,Name,PROF1,PROF2 from PROGRAMMER 
 where year(getdate())-year(DOB) = (Select min(year(getdate())-year(DOB))
 from PROGRAMMER where PROF1 like'DBASE' or PROF2 like'DBASE')

--23) Which Language is known by only one Programmer?
Select PROF1 from PROGRAMMER group by PROF1 
having PROF1 not in(Select PROF2 from PROGRAMMER) and count(PROF1)=1
union Select PROF2 from PROGRAMMER group by PROF2 having PROF2 
not in (Select PROF1 from PROGRAMMER) and count(PROF2)=1

--24) Who is the most experienced male programmer knowing PASCAL?
Select Name As Name,GENDER,year(getdate())-year(DOJ) As Exp 
from PROGRAMMER Where year(getdate())-year(DOJ)=(Select max(year(getdate())-year(DOJ)) from PROGRAMMER)
and GENDER='M' and PROF1='Pascal'and PROF2='Pascal'

--25) Who is the least experienced Programmer?
Select Name As Name,year(getdate())-year(DOJ) As Exp 
from PROGRAMMER Where year(getdate())-year(DOJ)=(Select min(year(getdate())-year(DOJ))from PROGRAMMER)

--26) Display the Number of Packages in Each Language for which Development Cost is less than 1000.
Select Count(TITLE) as'No of pack',DEVELOPIN as Language 
from SOFTWARE where DCOST<1000 Group By DEVELOPIN

--27) Display Highest, Lowest and Average Salaries for those earning more than 2000
Select MAX(Salary) as Max_salary,MIN(Salary) as Min_salary,
AVG(Salary) as Avg_salary from PROGRAMMER where Salary>2000