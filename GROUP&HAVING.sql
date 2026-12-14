CREATE TABLE Demo (
    ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Age INT,
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

SELECT*from demo;

INSERT INTO demo (ID, Name, Age, Department, Salary)
VALUES
(101, 'Hemanth', 21, 'IT', 30000),
(102, 'Arun', 23, 'HR', 25000),
(103, 'Priya', 24, 'IT', 45000),
(104, 'Ravi', 25, 'Sales', 35000),
(105, 'Kumar', 22, 'HR', 20000),
(106, 'Anu', 23, 'IT', 40000),
(107, 'Ram', 24, NULL, 28000);

-- ***** GROUP BY ******

SELECT Department, count(*) FROM Demo group by Department;

SELECT Department, round(avg(salary),2) as average_salary_depatement from demo group by Department;

SELECT Department, sum(salary) as average_salary_depatement from demo group by Department;

-- ***** HAVING ******

SELECT Department, sum(salary) as average_salary_depatement from demo group by Department having sum(salary)>=45000;

-- ****** ORDER BY *******

SELECT age, round(avg(salary),2) as avg_demo from demo GROUP by age having avg_demo>20000.0 order by avg_demo asc;

SELECT age, round(avg(salary),2) as avg_demo from demo GROUP by age having avg_demo>20000.0 order by avg_demo desc;

SELECT age, round(avg(salary),2),name as avg_demo from demo GROUP by age having avg_demo>20000.0 order by avg_demo asc, name desc;

-- ***** LIMIT ******

SELECT age, round(avg(salary),2) as avg_demo from demo GROUP by age having avg_demo>20000.0 order by avg_demo desc limit 3;


