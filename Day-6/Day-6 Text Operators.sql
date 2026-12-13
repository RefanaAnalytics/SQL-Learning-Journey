--TEXT OPERATIONS
--1.FORMAT
SELECT FORMAT('%s %s',name,city) FROM studentsinfo;
SELECT FORMAT('%s %s %I',name,city,COALESCE(age,'0')) FROM studentsinfo;
SELECT FORMAT('Information : %s %s %I',name,city,COALESCE(age,'0')) FROM studentsinfo;

--COALESCE
SELECT COALESCE(Age,'0') FROM studentsinfo;

--TO_CHAR
SELECT TO_CHAR(joined,'DD/MM/YY') FROM studentsinfo;

--UPPER/LOWER/INTCAPS

SELECT UPPER(city) FROM studentsinfo;
SELECT LOWER(city) FROM studentsinfo;
SELECT INITCAP(city) FROM studentsinfo;

--SUBSTRING

SELECT SUBSTRING(id,1,2) FROM studentsinfo;

--POSITION

SELECT POSITION('S' IN id) FROM studentsinfo;
SELECT STRPOS(id,'S') FROM studentsinfo;

--LENGTH
SELECT LENGTH(city) FROM studentsinfo;
SELECT city,SUBSTRING(city,LENGTH(city)-2) FROM studentsinfo;

--TRIM
SELECT LENGTH(name),LTRIM(name),RTRIM(name),TRIM(name) FROM studentsinfo
ORDER BY name;
--PADDING
SELECT LPAD(id,'10','*') FROM studentsinfo;
SELECT RPAD(id,'10','*') FROM studentsinfo;

--REPLACE
SELECT REPLACE(city,'Pondicherry','Pudhucherry') FROM studentsinfo;
--OVERLAY
SELECT OVERLAY (id PLACING'2024' FROM 1 FOR 2) FROM studentsinfo;
--REVERSE
SELECT REVERSE(city) FROM studentsinfo;

--LEFT/RIGHT
SELECT LEFT(id,2) FROM studentsinfo;
SELECT RIGHT(id,4) FROM studentsinfo;

--SPLIT_PART
SELECT SPLIT_PART(area,' ',1) FROM studentsinfo;
SELECT SPLIT_PART(area,' ',2) FROM studentsinfo;
SELECT * FROM studentsinfo;