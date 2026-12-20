--NASTED QUERIES
--LAYOFF LIST 
--Top 3 Salaried Employee From The Department has max salary expense

--1.Department has max salary expense 

SELECT * FROM employees;

SELECT department,SUM(salary) AS total FROM employees
GROUP BY department
ORDER BY total DESC
LIMIT 1

SELECT D.department FROM (
   SELECT department,SUM(salary) AS total FROM employees
   GROUP BY department
   ORDER BY total DESC
   LIMIT 1
) D


SELECT first_name || ' ' || last_name AS employee_name,salary
FROM employees 
WHERE salary IS NOT NULL AND department=(SELECT D.department FROM (
   SELECT department,SUM(salary) AS total FROM employees
   GROUP BY department
   ORDER BY total DESC
   LIMIT 1
  ) D
)
ORDER BY salary DESC 
LIMIT 3;