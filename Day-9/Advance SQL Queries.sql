--1.OVER
--ADD total paid columns 
SELECT *,SUM(paid) OVER() FROM paymentsinfo
--2.PARTITION BY 
--ADD the total column categorising by course
SELECT *,SUM(paid) OVER(PARTITION BY course)
FROM paymentsinfo
--3.ORDER BY Windows Function 
--Get the running payment
SELECT *,SUM(paid) OVER(ORDER BY date) FROM paymentsinfo
--4.Rows frame in windows function 
SELECT *,SUM(paid) OVER(ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) FROM paymentsinfo
SELECT *,SUM(paid) OVER(ROWS BETWEEN 3 PRECEDING AND CURRENT ROW) FROM paymentsinfo
--5.Range frame windows function 
--Logical Running payments
SELECT *,SUM(paid) OVER(ORDER BY DATE RANGE BETWEEN INTERVAL '4 days' PRECEDING AND CURRENT ROW)
FROM paymentsinfo
--6.Values Windows Function
--FIRST VALUE
--Highest salaried person on each dept
SELECT *,first_value(salary) OVER(PARTITION BY department ORDER BY salary DESC)
FROM (SELECT * FROM employees WHERE salary IS NOT NULL) E

WITH High_salary AS (
   SELECT *,first_value(salary) OVER(PARTITION BY department ORDER BY salary DESC)
   FROM (SELECT * FROM employees WHERE salary IS NOT NULL) E
)
SELECT first_name || ' ' || last_name AS employee_name,salary,department
FROM high_salary
WHERE salary=first_value
ORDER BY salary DESC
--LAST VALUE
--Lowest salaried person on each dept
SELECT *,LAST_VALUE(salary) OVER (PARTITION BY department ORDER BY salary DESC 
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
FROM employees

WITH low_salary AS (
SELECT *,LAST_VALUE(salary) OVER (PARTITION BY department ORDER BY salary DESC 
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING)
FROM employees
)
SELECT first_name || ' ' || last_name AS employee_name,salary,department
FROM low_salary
WHERE SALARY=last_value
ORDER BY salary
--NTH_VALUE
SELECT *,NTH_VALUE(salary,2) OVER(PARTITION BY department ORDER BY salary) AS nthvalue
FROM employees

WITH second_salary AS (
    SELECT *,NTH_VALUE(salary,2) OVER(PARTITION BY department ORDER BY salary) AS nthvalue
    FROM employees
)
SELECT first_name || ' ' || last_name AS employee_name,salary,department
FROM second_salary
WHERE salary=nthvalue