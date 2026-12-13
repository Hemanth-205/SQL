-- ******** DATA TYPE & CONSTRAINT ******

Create table employees (
	 emp_id int Primary Key, name char(30), designation varchar(90), salary decimal(10,2), Joining_date date );
	 
Insert into employees (emp_id,name,designation,salary,Joining_date) VALUES (101,'Hemanth','HR',10000000.00,'2026-12-13');

Alter table employees add Joining_time time;

Update employees set Joining_time = '10:00:00' where emp_id =101;

select*from employees;

-- ****** CONSTRAINT *******

Create table constr (
	 emp_id int Primary Key, name char(30) NOT NULL, designation varchar(90), salary decimal(10,2)CHECK(salary>0), start_date date DEFAULT '2026-12-13' );
	 
DROP table constr;
	 
Insert into constr (emp_id,name,designation,salary) VALUES (101,'Hemanth','HR',10000000.00);
Insert into constr (emp_id,name,designation,salary) VALUES (102,'Hemanth','HR',109999.00);

select*from constr;