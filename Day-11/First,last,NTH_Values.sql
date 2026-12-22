--FIRST VALUE 

SELECT *,FIRST_VALUE(salary) OVER(PARTITION BY department ORDER BY salary DESC) AS first_values
FROM (SELECT * FROM employees WHERE salary IS NOT NULL) E

WITH high_salary AS (
    SELECT *,FIRST_VALUE(salary) OVER(PARTITION BY department ORDER BY salary DESC) AS first_values
	FROM (SELECT * FROM employees WHERE salary IS NOT NULL) E
)
SELECT first_name || ' ' || last_name AS employee_name,department,salary
FROM high_salary
WHERE salary=first_values

--LAST VALUE
SELECT *,LAST_VALUE(salary) OVER(PARTITION BY department ORDER BY salary DESC) AS low_value
FROM (SELECT * FROM employees WHERE salary IS NOT NULL) E

WITH low_salary AS (
    SELECT *,LAST_VALUE(salary) OVER(PARTITION BY department ORDER BY salary DESC) AS low_value
    FROM (SELECT * FROM employees WHERE salary IS NOT NULL) E
) 

SELECT first_name || ' ' || last_name AS employee_name,department,salary 
FROM low_salary
WHERE salary=low_value
ORDER BY salary 

--NTH_VALUE
SELECT *,NTH_VALUE(salary,3) OVER(PARTITION BY department ORDER BY salary) nth_values
FROM (SELECT * FROM employees WHERE salary IS NOT NULL) E

WITH middle_value AS (
    SELECT *,NTH_VALUE(salary,3) OVER(PARTITION BY department ORDER BY salary) nth_values
    FROM (SELECT * FROM employees WHERE salary IS NOT NULL) E
)
SELECT first_name || ' ' || last_name AS employee_name,department,salary
FROM middle_value 
WHERE salary=nth_values
ORDER BY salary 
