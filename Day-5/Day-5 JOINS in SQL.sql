--JOINS IN SQL
--CARSTESIAN JOIN 

SELECT name,paid FROM studentsinfo,paymentsinfo;
SELECT S.name,C.name FROM studentsinfo S,courseinfo C;

--INNER JOIN

SELECT student,paid FROM paymentsinfo
WHERE paid>15000;

SELECT S.name,P.paid
FROM studentsinfo S
INNER JOIN paymentsinfo P
ON S.id=P.student
WHERE paid>15000;

--LEFT JOIN (give preference for left side table)

SELECT S.name,P.*
FROM studentsinfo S
LEFT JOIN paymentsinfo P
ON S.id=P.student;

--RIGHT JOIN (give preference for right side table)

SELECT S.name,P.*
FROM studentsinfo S
RIGHT JOIN paymentsinfo P
ON S.id=P.student;

--FULL JOIN (show full details from given tables)

SELECT S.*,P.*
FROM studentsinfo S
FULL JOIN paymentsinfo P
ON S.id=P.student;

--SELF JOIN

SELECT H1.manager_id,H2.first_name AS Manager,H1.First_name AS Team_members
FROM hrdata H1
JOIN hrdata H2
ON H1.manager_id=h2.employee
ORDER BY manager_id;


SELECT * FROM studentsinfo;
SELECT * FROM courseinfo;
SELECT * FROM paymentsinfo;
SELECT * FROM hrdata;