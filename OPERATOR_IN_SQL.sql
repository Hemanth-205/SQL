-- ******** OPERATOR IN SQL ********

CREATE TABLE operator (
    ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Age INT,
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

INSERT INTO operator (ID, Name, Age, Department, Salary)
VALUES
(101, 'Hemanth', 21, 'IT', 30000),
(102, 'Arun', 23, 'HR', 25000),
(103, 'Priya', 24, 'IT', 45000),
(104, 'Ravi', 25, 'Sales', 35000),
(105, 'Kumar', 22, 'HR', 20000),
(106, 'Anu', 23, 'IT', 40000),
(107, 'Ram', 24, NULL, 28000);


SELECT name,salary from operator where salary >= 20000;

SELECT *from operator WHERE not id = 101;

SELECT * FROM operator WHERE salary BETWEEN 20000 and 30000;

SELECT * from operator where Department = 'IT' or Department = 'HR';

SELECT * from operator WHERE Department in ('IT','HR');

SELECT name FROM operator WHERE name like '%A';

SELECT name FROM operator WHERE name like 'A%';

SELECT name FROM operator WHERE name like '    ';

SELECT name FROM operator WHERE name like 'A  ';

SELECT name FROM operator WHERE name is not null;

SELECT name FROM operator WHERE name is null;

SELECT name,salary*12 as anual_income from operator;

SELECT DISTINCT Department FROM operator;