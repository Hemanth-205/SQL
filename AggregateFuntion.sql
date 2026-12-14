CREATE TABLE AggregateFuntion (
    ID INT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Age INT,
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

SELECT*from AggregateFuntion;

INSERT INTO AggregateFuntion (ID, Name, Age, Department, Salary)
VALUES
(101, 'Hemanth', 21, 'IT', 30000),
(102, 'Arun', 23, 'HR', 25000),
(103, 'Priya', 24, 'IT', 45000),
(104, 'Ravi', 25, 'Sales', 35000),
(105, 'Kumar', 22, 'HR', 20000),
(106, 'Anu', 23, 'IT', 40000),
(107, 'Ram', 24, NULL, 28000);

-- ***** COUNT *****

SELECT count(*) from AggregateFuntion WHERE Department = 'IT';

SELECT count(salary) as total_salary from AggregateFuntion;

SELECT count(DISTINCT salary) as total_salary from AggregateFuntion;

-- **** SUM ****

SELECT SUM(salary) from AggregateFuntion;

SELECT sum(salary) as total_salary from AggregateFuntion WHERE salary >= 40000;

SELECT sum(salary) as total_salary_HR from AggregateFuntion where Department = 'IT';

-- **** AVG ****

SELECT avg(salary) from AggregateFuntion;

SELECT round(avg( distinct salary),2) as avg_round_salary from AggregateFuntion;

-- ******* MIN & MAX ******

SELECT min(salary) as low_salary from AggregateFuntion;
SELECT max(salary) from AggregateFuntion;


