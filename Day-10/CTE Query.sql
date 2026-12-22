--How many employees are earning a salary higher than company's average salary categorized by gender 
SELECT * FROM employees;
--1. Finding average salary of the company
SELECT AVG(salary) FROM employees

--2. Finding employee salary higher than company average salary
WITH avgsalary AS(
    SELECT AVG(salary) AS average FROM employees
)
SELECT * FROM avgsalary;
--3.Categorising by grnder
WITH filtering_employees AS (
WITH avgsalary AS(
    SELECT AVG(salary) AS average FROM employees
)
SELECT gender,COUNT(gender) FROM employees
GROUP BY gender
)
SELECT * FROM filtering_employees;