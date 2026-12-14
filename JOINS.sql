-- ****** TABLE 1 *******

CREATE TABLE J_Employee (
    Emp_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Dept_ID INT,
    Salary INT,
    Manager_ID INT
);

INSERT INTO J_Employee VALUES
(101, 'Hemanth', 1, 30000, 103),
(102, 'Arun', 2, 25000, 104),
(103, 'Priya', 1, 45000, NULL),
(104, 'Ravi', 3, 35000, NULL),
(105, 'Kumar', 2, 20000, 104),
(106, 'Ram', NULL, 28000, 103);

-- ****** TABLE 2 ******

CREATE TABLE J_Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

INSERT INTO J_Department VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Sales'),
(4, 'Finance');



-- ******** INNER JOIN ***********

SELECT e.name,d.Dept_Name from J_Employee e INNER JOIN J_Department d on e.Dept_ID = d.Dept_ID;


-- ********** LEFT Join ***********

SELECT e.name, d.Dept_Name from J_Employee e LEFT JOIN J_Department d on e.Dept_ID = d.Dept_ID;

-- ********** RIGHT Join ***********

SELECT e.name, d.Dept_Name from J_Employee e RIGHT JOIN J_Department d on e.Dept_ID = d.Dept_ID;

-- ******** FULL OUTER JOIN **********

SELECT e.name, d.Dept_Name from J_Employee e FULL OUTER JOIN J_Department d on e.Dept_ID = d.Dept_ID;

-- ******* CROSS JOIN ********

SELECT E.name, D.Dept_Name FROM J_Employee E CROSS JOIN J_Department D;