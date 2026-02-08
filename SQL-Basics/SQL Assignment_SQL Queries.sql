--Assignment – SQL Queries 

--Tasks to be performed:

--1. Find out the selling cost AVG for packages developed in Pascal.
Select avg(SCOST)'Avg Cost'from Software where DEVELOPIN Like'PASCAL'

--2. Display Names, Ages of all Programmers.
Select Name As Name,year(getdate())-year(DOB)As Age from Programmer

--3. Display the Names of those who have done the DAP Course.
Select Name, COURSE from Studies where COURSE='DAP'

--4. Display the Names and Date of Births of all Programmers Born in January.
Select Name,DOB,DATENAME(Month,DOB)Month from Programmer where DATENAME(Month,DOB)='JANUARY'

--5. What is the Highest Number of copies sold by a Package?
Select max(SOLD)from Software

--6. Display lowest course Fee.
Select min(COURSE_FEE)from Studies

--7. How many programmers done the PGDCA Course?
Select count(Name)from Studies where COURSE='PGDCA'

--8.How much revenue has been earned through sales of Packages Developed in C.
Select Sum(SOLD*SCOST)As Revenue from Software where DEVELOPIN='C'

--9.Display the Details of the Software Developed by Ramesh.
Select*from Software where Name='Ramesh'

--10.How many Programmers Studied at Sabhari?
Select Count(Name)As'No. of Programmers'from Studies where INSTITUTE='Sabhari'

--11.Display details of Packages whose sales crossed the 2000 Mark.
Select*from Software where(SOLD*SCOST)>2000

--12.Display the Details of Packages for which Development Cost have been recovered.
Select*from Software where(SOLD*SCOST)>DCOST

--13.What is the cost of the costliest software development in Basic?
Select max(SCOST)As'Costliest Software'from Software where DEVELOPIN='Basic'

--14.How many Packages Developed in DBASE?
Select Count(DEVELOPIN)As'Total'from Software where DEVELOPIN='DBASE'

--15.How many programmers studied in Pragathi?
Select Count(Name)As'No. of Programmers'from Studies where INSTITUTE='Pragathi'

--16.How many Programmers Paid 5000 to 10000 for their course?
Select Count(Name)As'No. of Programmers'from Studies where COURSE_FEE>=5000 and COURSE_FEE<=10000

--17.What is AVG Course Fee?
Select avg(COURSE_FEE)as Avergae from Studies

--18.Display the details of the Programmers Knowing C.
Select*from Programmer where Prof1='C'and Prof2='C'

--19.How many Programmers know either COBOL or PASCAL?
Select*from Programmer where Prof1 in('COBOL','PASCAL') and Prof2 in('COBOL','PASCAL')

--20.How many Programmers Don’t know PASCAL and C?
Select count(Name)As'No.of Programmer'from Programmer where Prof1 not in('PASCAL','C') 
and Prof2 not in('PASCAL','C')

--21.How old is the Oldest Male Programmer?
Select Max(year(getdate())-year(DOB))As Age from Programmer where Sex='M'

--22.What is the AVG age of Female Programmers?
Select avg(year(getdate())-year(DOB))As Age from Programmer where Sex='F'

--23.Calculate the Experience in Years for each Programmer and Display with their names in Descending order.
Select Name As Name,year(getdate())-year(DOJ)As'Exp'from Programmer Order by Name Desc 

--24.Who are the Programmers who celebrate their Birthday’s During the Current Month?
Select Name from Programmer where Month(getdate())=Month(DOB)

--25.How many Female Programmers are there?
Select count(Name)'No.of Female Programmer'from Programmer where GENDER='F'

--26.What are the Languages studied by Male Programmers.
Select Distinct Prof1 as'Langauge'From Programmer where GENDER='M'
UNION Select Distinct Prof2 as'Langauge'From Programmer where GENDER='M'

--27.What is the AVG Salary?
Select Avg(Salary)'Average Salary'from Programmer

--28.How many people draw salary 2000 to 4000?
Select Name'No.of Programer'from Programmer Where Salary Between 2000 and 4000

--29.Display the details of those who don’t know Clipper, COBOL or PASCAL.
Select*from Programmer where Prof1 not in('Clipper','COBOL','PASCAL') 
and Prof2 not in('Clipper','COBOL','PASCAL')

--30.Display the Cost of Package Developed By each Programmer.
Select Name,sum(DCOST*SOLD)AS Total_Cost from Software Group by Name 

--31.Display the sales values of the Packages Developed by the each Programmer.
Select Name,sum(SCOST*SOLD)AS Total_sold from Software Group by Name

--32.Display the Number of Packages sold by Each Programmer.
Select Name,Count(SOLD)'No.of Sold'from Software Group by Name

--33.Display the sales cost of the packages Developed by each Programmer Language wise
Select DEVELOPIN,sum(SCOST)'Cost of Sales'from Software Group by DEVELOPIN

--34.Display each language name with AVG Development Cost, AVG Selling Cost and AVG Price per Copy.
Select DEVELOPIN,avg(DCOST)'Avg DCOST',avg(SCOST)'Avg SCOST',Avg(SCOST/SOLD)'Avg Price Per Copy'
from Software Group by DEVELOPIN 

--35.Display each programmer’s name, costliest and cheapest Packages Developed by him or her.
Select Name,max(DCOST)'Costliest',min(DCOST)'Cheapest'from Software Group by Name

--36.Display each institute name with number of Courses, Average Cost per Course.
Select INSTITUTE as'Institute Name',Count(COURSE)'No.of Courses',
avg(COURSE_FEE)'Cost per course'from Studies Group by INSTITUTE

--37.Display each institute Name with Number of Students.
Select INSTITUTE as'Institute Name',Count(Name)'No.of Student'from Studies Group by INSTITUTE 

--38.Display Names of Male and Female Programmers. Gender also.
Select Name,Gender from Programmer Order by Gender 

--39.Display the Name of Programmers and Their Packages.
Select Name,DEVELOPIN from Software Order by Name

--40.Display the Number of Packages in Each Language Except C and C++.
Select count(DEVELOPIN)'No of Packages'from Software where DEVELOPIN not in ('C','CPP')

--41.Display the Number of Packages in Each Language for which Development Cost is less than 1000.
Select Count(DEVELOPIN)as'No of pack',DEVELOPIN as Language from Software where DCOST<1000 Group By DEVELOPIN 

--42.Display AVG Difference between SCOST, DCOST for Each Package.
Select DEVELOPIN as'No of pack',avg(SCOST-DCOST)AVG from Software Group By DEVELOPIN 

--43.Display the total SCOST, DCOST and amount to Be Recovered for each Programmer 
     --for Those Whose Cost has not yet been Recovered.
Select sum(SCOST),Sum(DCOST),sum(DCOST-(SCOST*DCOST))from Software Group by Name
Having sum(DCOST)>sum(SOLD*SCOST)

--44.Display Highest, Lowest and Average Salaries for those earning more than 2000.
Select MAX(Salary) Max,MIN(Salary) Min,AVG(Salary) Avg from Programmer where Salary>2000

--45.Who is the Highest Paid C Programmers?
Select*from Programmer where Salary=(Select max(Salary) from Programmer where Prof1='C'and Prof2='C')

--46.Who is the Highest Paid Female COBOL Programmer?
Select*from Programmer where Salary=(Select max(Salary)from Programmer
where Prof1='COBOL'and Prof2='COBOL'and Gender='F')


--47.Display the names of the highest paid programmers for each Language.
WITH CTE AS(Select Distinct Name, Salary, Prof1 Prof from Programmer 
UNION Select Distinct Name, Salary, Prof2 Prof from Programmer)
Select p1.Name, p1.PROF, p1.Salary from CTE p1 
LEFT JOIN CTE p2 ON p1.Prof = p2.Prof AND p1.Salary < p2.Salary where p2.Name IS NULL

--48.Who is the least experienced Programmer.
Select Name As Name,year(getdate())-year(DOJ)As Exp from Programmer 
Where year(getdate())-year(DOJ)=(Select min(year(getdate())-year(DOJ))from Programmer)

--49.Who is the most experienced male programmer knowing PASCAL.
Select Name As Name,Gender,year(getdate())-year(DOJ)As Exp from Programmer 
Where year(getdate())-year(DOJ)=(Select max(year(getdate())-year(DOJ))from Programmer)
and Gender='M'and Prof1='Pascal'and Prof2='Pascal'

--50.Which Language is known by only one Programmer?
Select Prof1 Prof from Programmer group by Prof1 
having Prof1 not in(Select Prof2 from Programmer) and count(Prof1)=1
union Select Prof2 from Programmer group by Prof2 having Prof2 not in 
(Select Prof1 from Programmer) and count(Prof2)=1

--51.Who is the Above Programmer Referred in 50?

--52.Who is the Youngest Programmer knowing DBASE?
Select year(getdate())-year(DOB)Age,Name,Prof1,Prof2 from Programmer 
where year(getdate())-year(DOB) = (Select min(year(getdate())-year(DOB))from Programmer 
where Prof1 like'DBASE'or Prof2 like'DBASE')

--53.Which Female Programmer earning more than 3000 does not know C, C++, ORACLE or DBASE?
Select*from Programmer where Gender='F'and Salary>3000 and (Prof1 not in('C','C++','ORACLE','DBASE') 
or Prof2 not in('C','CPP','ORACLE','DBASE'))

--54.Which Institute has most number of Students?
Select Top 1 INSTITUTE,count(name)'No of Student'from Studies Group by INSTITUTE Order by count(name) Desc 

--55.What is the Costliest course?
Select COURSE from Studies where COURSE_FEE= (Select max(COURSE_FEE)from Studies)

--56.Which course has been done by the most of the Students?
Select Top 1 COURSE,count(name)'No of Student'
from Studies Group by COURSE Order by count(name) Desc 

--57.Which Institute conducts costliest course.
Select INSTITUTE,COURSE,COURSE_FEE from Studies 
where COURSE_FEE=(Select max(COURSE_FEE)from Studies)

--58.Display the name of the Institute and Course, which has below AVG course fee.
Select INSTITUTE'Institute',COURSE,COURSE_FEE from Studies 
where COURSE_FEE<(Select avg(COURSE_FEE)from Studies)


--59.Display the names of the courses whose fees are within 1000 (+ or -) of the Average Fee
Select INSTITUTE'Institute',COURSE,COURSE_FEE from Studies 
where COURSE_FEE<(Select avg(COURSE_FEE)+1000 from Studies) 
and COURSE_FEE>(Select avg(COURSE_FEE)-1000 from Studies)

--60.Which package has the Highest Developmentcost?
Select DEVELOPIN,DCOST from Software where DCOST=(select max(DCOST)from Software)

--61.Which course has below AVG number of Students?
Select COURSE,count(name)'No of Student'from Studies Group by COURSE 
having count(name)<(Select avg(count(name))from Studies Group by count(Name)

--62.Which Package has the lowest selling cost?
Select DEVELOPIN,SCOST from Software where SCOST=(Select min(SCOST)from Software)

--63.Who Developed the Package that has sold the least number of copies?
Select Name,SOLD from Software where SOLD=(Select min(SOLD)from Software)

--64.Which language has used to develop the package, which has the highest sales amount?
Select DEVELOPIN,SCOST from Software where SCOST=(Select max(SCOST)from Software)

--65.How many copies of package that has the least difference between development and selling cost where sold.
Select DEVELOPIN,SOLD from Software where DEVELOPIN=(Select DEVELOPIN 
from Software Where(DCOST-SCOST)=(Select min(DCOST-SCOST)from Software))

--66.Which is the costliest package developed in PASCAL.
Select DEVELOPIN from Software where DCOST=(select max(DCOST)
from Software where DEVELOPIN='PASCAL')

--67.Which language was used to develop the most number of Packages.
Select DEVELOPIN from Software Group By DEVELOPIN 
having max(DEVELOPIN)=(select max(DEVELOPIN)from Software)

--68.Which programmer has developed the highest number of Packages?
Select Name from Software Group By Name having max(SOLD)=(select max(SOLD)from Software)


--69.Who is the Author of the Costliest Package?
Select Name,DCOST from Software where DCOST=(Select max(DCOST)from Software)

--70.Display the names of the packages, which have sold less than the AVG number of copies.
Select DEVELOPIN from Software where SOLD<(Select avg(SOLD)from Software)

--71.Who are the authors of the Packages, which have recovered more than double the Development cost?
Select Name from Software where SOLD*SCOST>2*DCOST

--72.Display the programmer Name and the cheapest packages developed by them in each language.
Select Name,DEVELOPIN from Software where DCOST in(Select min(DCOST)
from Software Group by DEVELOPIN)

--73.Display the language used by each programmer to develop the Highest Selling and Lowest-selling package.
Select Name,DEVELOPIN from Software where SOLD in(Select max(SOLD) 
from Software Group by Name) Union Select Name,DEVELOPIN 
from Software where SOLD in(Select min(SOLD)from Software Group by Name)

--74.Who is the youngest male Programmer born in 1965?
Select Name from Programmer where DOB=(Select max(DOB)
from Programmer where year(DOB) like'1965')

--75.Who is the oldest Female Programmer who joined in 1992?
Select Name from Programmer where DOJ=(Select min(DOJ)from Programmer 
where year(DOJ) like'1992'and Gender='F')

--76.In which year was the most number of Programmers born.
Select Distinct year(DOB)from Programmer where year(DOJ)=(Select min(year(DOJ))from Programmer)

--77.In which month did most number of programmers join?
Select Distinct DATENAME(Month,DOJ)Month from Programmer 
where DATENAME(Month,DOJ)=(Select Min(DATENAME(Month,DOJ))from Programmer)

--78.In which language are most of the programmer’s proficient.

--79.Who are the male programmers earning below the AVG salary of FemaleProgrammers?
Select Name from Programmer where Gender='M'and Salary< (Select(avg(Salary))from Programmer where Gender='F')

--80.Who are the Female Programmers earning more than the Highest Paid?
Select Name from Programmer where Gender like'F'AND Salary>(Select(max(Salary))
from Programmer where Gender like'M')

--81.Which language has been stated as the proficiency by most of the Programmers?
Select Prof1 from Programmer Group by Prof1 having Prof1= (Select max(Prof1)from Programmer)
Union Select Prof2 from Programmer Group by Prof2 having Prof2=(Select max(Prof2)from Programmer)


--82.Display the details of those who are drawing the same salary.
Select Name,Salary from Programmer where Salary= any(select Salary from Programmer p 
Group by Salary having Salary=p.Salary and count(*)>1)

--83.Display the details of the Software Developed by the Male Programmers Earning More than 3000/-.
Select s.*from Programmer p,Software s where p.Name=s.Name and Salary>3000 and Gender='M'

--84.Display the details of the packages developed in Pascal by the Female Programmers.
Select s.*from Programmer p,Software s where p.Name=s.Name and Gender='F'and DEVELOPIN='Pascal'

--85.Display the details of the Programmers who joined before 1990.
Select*from Progrmmer where year(DOB)<1990

--86.Display the details of the Software Developed in C By female programmers of Pragathi.
Select s.*from Software s,Studies st,Programmer p where s.Name=st.Name 
and p.Name=s.Name and Gender='F'and INSTITUTE='Pragathi'

--87.Display the number of packages, No. of Copies Sold and sales value of each programmer institute wise.
Select st.INSTITUTE,count(s.DEVELOPIN)'Packages',count(s.SOLD)'Sold',sum(s.SOLD*s.SCOST)'Sale_value'
from software s,studies st where s.Name=st.Name Group by st.INSTITUTE 

--88.Display the details of the software developed in DBASE by Male Programmers, 
    --who belong to theinstitute in which most number of Programmers studied.
	
--89.Display the details of the software Developed by the male programmers Born before 1965 
   --and female programmers born after 1975.
Select s.*from Programmer p,Software s where s.Name=p.Name and Gender='M'
and year(DOB)<1964 or Gender='F'and year(DOB)>1975 

--90.Display the details of the software that has developed in the language which is neither the first nor
    --the second proficiency of the programmers.
Select s.*from Programmer p,Software s where s.name=p.name and(DEVELOPIN<>Prof1 and DEVELOPIN<>Prof2)

--91.Display the details of the software developed by the male students of Sabhari.
Select s.*from Programmer p,Software s,Studies st where p.Name=s.Name 
and s.Name=st.Name and Gender='M'and INSTITUTE='Sabhari'

--92.Display the names of the programmers who have not developed any packages.
Select Name from Programmer where Name not in(select Name from Software)

--93.What is the total cost of the Software developed by the programmers of Apple?
Select sum(SCOST)from Software s,Studies st where s.Name=st.Name and INSTITUTE='APPLE'
--94.Who are the programmers who joined on the same day?
select p1.Name,p1.DOJ from Programmer p1,Programmer P2 where p1.DOJ=p2.DOJ and p1.name<>p2.name 

--95.Who are the programmers who have the same Prof2?
Select Name from Programmer where Prof2= any(Select Prof2 from Programmer
Group by Prof2 having count(*) >1)

--96.Display the total sales value of the software, institute wise.
select st.INSTITUTE,sum(s.SOLD*s.SCOST)'Sale_Value'from software s,studies st 
where st.name=s.name group by st.INSTITUTE 

--97.In which institute does the person who developed the costliest package studied.
Select INSTITUTE from Software st,Studies s where s.name=st.name 
group by INSTITUTE,DCOST having max(DCOST)=(select max(DCOST)from Software)

--98.Which language listed in prof1, prof2 has not been used to develop any package.
Select Prof1 from Programmer where Prof1 not in(select DEVELOPIN from software)
UNION Select Prof2 from Programmer where Prof2 not in(select DEVELOPIN from software)

--99.How much does the person who developed the highest selling package earn and what course did HE/SHE undergo.
select p.Salary,st.Course from Programmer p,Software s,Studies st 
where p.name=s.name and s.name=st.name and SCOST=(select max(SCOST)from Software)


--100.What is the AVG salary for those whose software sales is more than 50,000/-.
Select avg(Salary) from Programmer p,Software s where p.Name=s.Name and SOLD*SCOST>50000

--101.How many packages were developed by students, who studied in institute that charge the lowest course fee?
select count(s.name)'Packages'from Software s,Studies st where s.name=st.name Group by s.name,COURSE_FEE 
having min(COURSE_FEE)=(select min(COURSE_FEE)from Studies)

--102.How many packages were developed by the person who developed the cheapest package, wheredid HE/SHE study?
Select count(*)from Programmer p,Software s where s.name=p.name Group by DEVELOPIN
having min(DCOST)=(select min(DCOST)from software)

--103.How many packages were developed by the female programmers earning more than the highest paid male programmer?
select count(DEVELOPIN)from programmer p,software s where s.name=p.name and Gender='F'
and salary>(select max(salary)from programmer p,software s where s.name=p.name and Gender='M')

--104.How many packages are developed by the most experienced programmer form BDPS.
select count(*)from Software s,Programmer p where p.name=s.name group by DOJ 
having max(DOJ)=(select max(DOJ)from Studies st,Programmer p,Software s where p.name=s.name 
and st.name=p.name and (INSTITUTE='BDPS'))

--105.List the programmers (form the software table) and the institutes they studied
select Name,INSTITUTE from Studies where Name not in(select Name from Software)

--106.List each PROF with the number of Programmers having that PROF and the number of the packages inthat PROF.
Select count(*),sum(SCOST*SOLD-DCOST)'PROFIT'from Software 
where DEVELOPIN in (select Prof1 from Programmer)Group by DEVELOPIN 

--107.List the programmer names (from the programmer table) and No. Of Packages each has developed.
Select s.name,count(DEVELOPIN)from Programmer p,Software s where p.name=s.name Group by s.name
