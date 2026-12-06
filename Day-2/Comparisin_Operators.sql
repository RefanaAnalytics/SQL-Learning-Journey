-- Day 2: Comparison Operators

SELECT * FROM employee
WHERE location = 'Madurai';

SELECT * FROM employee
WHERE salary > 25000;

SELECT * FROM employee
WHERE age BETWEEN 30 AND 40;

SELECT * FROM employee
WHERE age IN (20,22,25,30);

SELECT * FROM employee
WHERE salary IS NULL;
