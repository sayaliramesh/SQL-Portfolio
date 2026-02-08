--SQL FUNCTIONS - ASSIGNMENT

SELECT * FROM STUDIES
SELECT * FROM PROGRAMMER
SELECT * FROM SOFTWARE

--1. What is the cost of the costliest software development in Basic?
Select max(SCOST) As'Costliest Software' from SOFTWARE where DEVELOPIN='BASIC'

--2. Display details of Packages whose sales crossed the 2000 Mark.
Select * from SOFTWARE where (SCOST*SOLD) >2000

--3. Who are the Programmers who celebrate their Birthdays during the Current Month?
Select NAME from PROGRAMMER where Month(getdate())=Month(DOB)

--4. Display the Cost of Package Developed By each Programmer.
Select Name,sum(DCOST*SOLD) AS Total_Cost from SOFTWARE Group by Name

--5. Display the sales values of the Packages Developed by each Programmer.
Select Name,sum(SCOST*SOLD) AS Total_sold from SOFTWARE Group by Name

--6. Display the Number of Packages sold by Each Programmer.
Select  NAME,count(SOLD) AS 'Number of Packages' from SOFTWARE group by NAME

--7. Display each programmer’s name, costliest and cheapest Packages Developed by him or her.
Select NAME, max(DCOST) AS 'Costliest',min(DCOST) AS 'Cheapest'from SOFTWARE Group by NAME

--8. Display each institute name with the number of Courses, Average Cost per Course.
Select INSTITUTE AS 'Institute Name',Count(COURSE) AS 'No.of Courses',
avg(COURSE_FEE) AS 'Avg Cost per course'from STUDIES Group by INSTITUTE

--9. Display each institute Name with Number of Students.
Select INSTITUTE AS 'Institute Name',Count(NAME)AS 'Number of Students' from STUDIES Group by INSTITUTE

--10. List the programmers (form the software table) and the institutes they studied.
Select NAME,INSTITUTE from STUDIES where NAME not in(select NAME from SOFTWARE)

--11. How many packages were developed by students, who studied in institute that charge the
    --lowest course fee?
select count(s.DEVELOPIN)'Packages'from SOFTWARE s,
STUDIES st where s.name=st.name Group by s.name,COURSE_FEE 
having min(COURSE_FEE)=(select min(COURSE_FEE)from STUDIES)

--12. What is the AVG salary for those whose software sales is more than 50,000/-.
Select avg(Salary) AS Avg_salary from PROGRAMMER p,SOFTWARE s where p.Name=s.Name and SOLD*SCOST>50000

--13. Which language listed in prof1, prof2 has not been used to develop any package.
Select PROF1 from PROGRAMMER where PROF1 not in(select DEVELOPIN from SOFTWARE)
UNION Select PROF2 from PROGRAMMER where PROF2 not in(select DEVELOPIN from SOFTWARE)

--14. Display the total sales value of the software, institute wise.
Select st.INSTITUTE,sum(s.SOLD*s.SCOST) AS 'Sale_Value'from SOFTWARE s,studies st 
where st.name=s.name group by st.INSTITUTE

--15. Display the details of the Software Developed in C By female programmers of Pragathi.
Select s.* from SOFTWARE s,STUDIES st,PROGRAMMER p where s.Name=st.Name 
and p.Name=s.Name and GENDER='F'and INSTITUTE='PRAGATHI'

--16. Display the details of the packages developed in Pascal by the Female Programmers.
Select s.* from SOFTWARE s, PROGRAMMER p where p.Name=s.Name and GENDER='F'and DEVELOPIN = 'PASCAL'

--17. Which language has been stated as the proficiency by most of the Programmers?
Select PROF1 from PROGRAMMER Group by PROF1 
having PROF1= (Select max(PROF1)from PROGRAMMER)Union Select PROF2 
from PROGRAMMER Group by  PROF2 having PROF2 = (Select max(PROF2)from PROGRAMMER)

--18. Who is the Author of the Costliest Package?
Select Name,DCOST from SOFTWARE where DCOST=(Select max(DCOST)from SOFTWARE)

--19. Which package has the Highest Development cost?
Select DEVELOPIN,DCOST from SOFTWARE where DCOST=(select max(DCOST)from SOFTWARE)

--20. Who is the Highest Paid Female COBOL Programmer?
Select * from PROGRAMMER where SALARY=(Select max(SALARY)from PROGRAMMER 
where PROF1='COBOL'and PROF2='COBOL'and GENDER='F')

--21. Display the Name of Programmers and Their Packages.
Select Name,DEVELOPIN from SOFTWARE Order by Name

--22. Display the Number of Packages in Each Language Except C and C++.
Select count(DEVELOPIN) AS 'No of Packages' from SOFTWARE where DEVELOPIN not in ('C','CPP')

--23. Display AVG Difference between SCOST, DCOST for Each Package.
Select DEVELOPIN as'No of pack',avg(SCOST-DCOST) AS AVG from SOFTWARE Group By DEVELOPIN

--24. Display the total SCOST, DCOST and amount to Be Recovered for each Programmer for
     --Those Whose Cost has not yet been Recovered.
Select sum(SCOST),Sum(DCOST),sum(DCOST-(SCOST*DCOST))from SOFTWARE 
Group by Name Having sum(DCOST)>sum(SOLD*SCOST)

--25. Who is the Highest Paid C Programmers?
Select*from PROGRAMMER where SALARY=(Select max(SALARY)from PROGRAMMER where PROF1='C'and PROF2='C')

--26. Who is the Highest Paid Female COBOL Programmer?
Select*from PROGRAMMER where SALARY=(Select max(SALARY)from PROGRAMMER 
where PROF1='COBOL'and PROF2='COBOL'and GENDER='F')
