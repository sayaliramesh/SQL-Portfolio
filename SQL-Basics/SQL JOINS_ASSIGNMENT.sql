--SQL - JOINS -> ASSIGNMENT

SELECT * FROM STUDIES
SELECT * FROM PROGRAMMER
SELECT * FROM SOFTWARE

--1. How many Programmers Don’t know PASCAL and C
Select count(Name) As 'No.of Programmer'
from PROGRAMMER where PROF1 not in('PASCAL','C') 
and PROF2 not in('PASCAL','C')

--2. Display the details of those who don’t know Clipper, COBOL or PASCAL.
Select * From PROGRAMMER where PROF1 not in('CLIPPER','COBOL','PASCAL') 
and PROF2 not in('CLIPPER','COBOL','PASCAL')

--3. Display each language name with AVG Development Cost, AVG Selling Cost and AVG Price per Copy.
Select DEVELOPIN, avg(DCOST) as 'AVG Development Cost',avg(SCOST) as 'AVG Selling Cost',avg(SOLD) as 'AVG Price per Copy'
from SOFTWARE group by DEVELOPIN

--4. List the programmer names (from the programmer table) and No. Of Packages each has developed.
Select s.name,count(DEVELOPIN) as 'No. of packages' from PROGRAMMER p,
Software s where p.name=s.name Group by s.name
 
--5. List each PROFIT with the number of Programmers having that PROF and the number of the
     --packages in that PROF.
Select count(*) as 'No. of programmers',sum(SCOST*SOLD-DCOST) as 'PROFIT' from SOFTWARE 
where DEVELOPIN in (select PROF1 from PROGRAMMER)Group by DEVELOPIN

--6. How many packages are developed by the most experienced programmer form BDPS.
select count(*) from SOFTWARE s,PROGRAMMER p where p.name=s.name 
group by DOJ having max(DOJ)=(select max(DOJ) from STUDIES st,PROGRAMMER p,SOFTWARE s 
where p.name=s.name and st.name=p.name and (Studies_Place='BDPS'))

--7. How many packages were developed by the female programmers earning more than the
    --highest paid male programmer?
select count(DEVELOPIN) from PROGRAMMER p,SOFTWARE s where s.name=p.name
and GENDER='F' and SALARY>(select max(SALARY)from PROGRAMMER p,SOFTWARE s 
where s.name=p.name and GENDER='M')

--8. How much does the person who developed the highest selling package earn and what course
    --did HE/SHE undergo.
select p.SALARY, st.COURSE from PROGRAMMER p,SOFTWARE s,STUDIES st
where p.name=s.name and s.name=st.name and SCOST=(select max(SCOST) from SOFTWARE)

--9. In which institute did the person who developed the costliest package study?
Select INSTITUTE from SOFTWARE st,STUDIES s where s.name=st.name 
group by INSTITUTE,DCOST having max(DCOST)=(select max(DCOST) from SOFTWARE)

--10. Display the names of the programmers who have not developed any packages.
Select Name from PROGRAMMER where Name not in(select Name from SOFTWARE)

--11. Display the details of the software that has developed in the language which is neither the
   --first nor the second proficiency
Select s.* from PROGRAMMER p,SOFTWARE s where s.name=p.name 
and(DEVELOPIN<>PROF1 and DEVELOPIN<>PROF2)

--12. Display the details of the software Developed by the male programmers Born before 1965
   --and female programmers born after 1975
Select s.* from PROGRAMMER p,SOFTWARE s where s.Name=p.Name
and GENDER='M'and year(DOB)<1965 or GENDER='F'and year(DOB)>1975

--13. Display the number of packages, No. of Copies Sold and sales value of each programmer
   --institute wise.
Select st.INSTITUTE,count(s.DEVELOPIN) as 'Packages',
count(s.SOLD) as 'Sold',sum(s.SOLD*s.SCOST) as 'Sale_value'
from SOFTWARE s,STUDIES st where s.Name=st.Name Group by st.INSTITUTE

--14. Display the details of the Software Developed by the Male Programmers Earning More than 3000/-
Select s.* from PROGRAMMER p,SOFTWARE s 
where p.Name=s.Name and SALARY>3000 and GENDER='M'

--15. Who are the Female Programmers earning more than the Highest Paid male?
Select Name from PROGRAMMER where GENDER like'F'
AND SALARY>(Select(max(Salary)) from PROGRAMMER where GENDER like'M')

--16. Who are the male programmers earning below the AVG salary of Female Programmers?
Select Name from PROGRAMMER where GENDER='M'
and SALARY< (Select(avg(Salary)) from PROGRAMMER where GENDER='F')

--17. Display the language used by each programmer to develop the Highest Selling and
   --Lowest-selling package.
Select Name,DEVELOPIN from SOFTWARE where SOLD in(Select max(SOLD)
from SOFTWARE Group by Name) Union Select Name,DEVELOPIN from SOFTWARE 
where SOLD in(Select min(SOLD) from SOFTWARE Group by Name)

--18. Display the names of the packages, which have sold less than the AVG number of copies.
Select DEVELOPIN Name from SOFTWARE 
where SOLD<(Select avg(SOLD) from SOFTWARE)

--19. Which is the costliest package developed in PASCAL.
Select DEVELOPIN Name from SOFTWARE where DCOST=(select max(DCOST) 
from SOFTWARE where DEVELOPIN='PASCAL')

--20. How many copies of the package that has the least difference between development and
    --selling cost were sold.
Select DEVELOPIN Name,SOLD from SOFTWARE where DEVELOPIN 
=(Select DEVELOPIN   from SOFTWARE Where(DCOST-SCOST)=(Select min(DCOST-SCOST) from SOFTWARE))

--21. Which language has been used to develop the package, which has the highest sales amount?
Select DEVELOPIN,SCOST from SOFTWARE
where SCOST=(Select max(SCOST)from SOFTWARE)

--22. Who Developed the Package that has sold the least number of copies?
Select NAME,SOLD from SOFTWARE
where SOLD=(Select min(SOLD)from SOFTWARE)

--23. Display the names of the courses whose fees are within 1000 (+ or -) of the Average Fee
Select INSTITUTE,COURSE,COURSE_FEE from STUDIES 
where COURSE_FEE<(Select avg(COURSE_FEE)+1000 from STUDIES) 
and COURSE_FEE>(Select avg(COURSE_FEE)-1000 from STUDIES)

--24. Display the name of the Institute and Course, which has below AVG course fee.
Select INSTITUTE,COURSE,COURSE_FEE from STUDIES
where COURSE_FEE < (Select avg(COURSE_FEE) from STUDIES)
 

--25. Which Institute conducts costliest course.
Select INSTITUTE,COURSE,COURSE_FEE from STUDIES
where COURSE_FEE = (Select max(COURSE_FEE) from STUDIES)

--26. What is the Costliest course?
Select  COURSE from STUDIES
where COURSE_FEE = (Select max(COURSE_FEE) from STUDIES)