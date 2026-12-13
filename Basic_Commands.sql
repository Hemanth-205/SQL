-- ******* DDL *********
-- **** CREATE ***

CREATE  table student(
student_id INT PRIMARY Key, age INT );

-- **** ALTER ADD ****

Alter table student add dept Varchar(90);
Alter table student add gender varchar(90);
Alter table learners add stipend int;

-- **** ALTER DROP ****

Alter table learners drop column stipend;

-- **** ALTER RENAME ****

ALTER TABLE student RENAME TO learners; 

-- ******* DML **********

-- //// INSERT ////

Insert into learners (student_id,age,dept,gender,stipend) values (101,20,'IT','male',5000),(102,20,'IT','male',5000);
Insert into learners (student_id,age,dept,gender,stipend) values (103,20,'IT','male',5000);
Insert into learners (student_id,age,dept,gender,stipend) values (102,20,'IT','male',5000);
SELECT*from learners;

-- //// MODIFY OR UPDATE ////

UPDATE learners set stipend = 6000 where student_id = 101;
SELECT*from learners;

-- //// DELETE ////

DELETE from learners where student_id=102;
SELECT*from learners;

-- **** DQL ****

Select * From learners;

SELECT student_id,stipend from learners;

SELECT*FROM learners WHERE stipend >5000; 

SELECT*FROM learners WHERE stipend = 5000; 

***** 