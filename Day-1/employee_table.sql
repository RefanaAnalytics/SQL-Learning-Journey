CREATE TABLE employee (
    employeeid INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age >= 18),
    Joinedate DATE
);

INSERT INTO employee
VALUES (1, 'Refana', 'user1@example.com',
20, '2026-04-10');

INSERT INTO employee
VALUES (2, 'Ziyana', 'user2@example.com',
21, '2026-04-08');

INSERT INTO employee
VALUES (3, 'Hameedha', 'user3@example.com',
26, '2026-04-09');

INSERT INTO employee
VALUES (4, 'Azlin', 'user4@example.com',
24, '2026-04-12');

INSERT INTO employee
VALUES (9, 'Kumar', 'user5@example.com',
36, '2026-04-16');

SELECT * FROM employee;
