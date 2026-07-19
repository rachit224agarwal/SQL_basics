CREATE DATABASE IF NOT EXISTS college;
USE college;

CREATE DATABASE temp1;
DROP DATABASE IF EXISTS temp1;

SHOW DATABASES;
SHOW TABLES;

create table student (
	id int primary key,
    name varchar(100),
    age tinyint not null
);

INSERT INTO student VALUES (1,"Rachit",21);
INSERT INTO student VALUES (2,"Ram",22);

SELECT * FROM student;

//hello 

CREATE DATABASE IF NOT EXISTS XYZ;
USE XYZ;
Create Table employee (
id int primary key,
name varchar(50),
salary float
);
Insert into employee values (
1,"adam",25000
);
Insert into employee values (
2,"bob",30000
);
Insert into employee values (
3,"casey",40000
);
select * from employee;

-- Day-2 New Table in college DB

Create table emp (
id int primary key,
name varchar(30),
salary int default 50000, -- assign values by default if not assigns manually
city varchar(20) 
);

INSERT INTO emp (id,name,salary,city) VALUES 
(101,"Himanshi",100000,"Delhi"),
(102,"Neha",120000,"Ghaziabad"),
(103,"Vipin",110000,"Delhi"),
(104,"Swati",120000,"Noida"),
(105,"Mani",120000,"Noida");

SELECT * FROM emp;
INSERT INTO emp (id,name,city) VALUES 
(106,"Parita","Delhi");

SELECT DISTINCT city FROM emp; -- do not show duplicate/unique values

SELECT * FROM emp WHERE salary > 100000; -- WHERE clause se sath +-*/% , AND,OR,NOT,IN,BETWEEN,ALL,LIKE,ANY , >,<,<=,>=,!=,= , &,|
SELECT * FROM emp WHERE salary > 100000 LIMIT 2;
SELECT * FROM emp ORDER BY city ASC;
SELECT * FROM emp ORDER BY city DESC;

SELECT COUNT(id) FROM emp;
SELECT AVG(salary) FROM emp;

SELECT city, AVG(salary) FROM emp GROUP BY city; -- GROUP BY clause , jinprr aggregate func nai hai un prr group by jarurr lagana hai eg city

SELECT city, AVG(salary) FROM emp GROUP BY city ORDER BY AVG(salary) DESC;

SELECT city, COUNT(id) FROM emp GROUP BY city HAVING MIN(salary) >= 100000; -- HAVING clause same as WHERE but use with GROUP BY clause
-- Kunki WHERE use nai hota GROUP BY ke sath
-- WHERE → filters rows before grouping
-- HAVING → filters groups after grouping

-- PRIORITY 
-- 1. FROM
-- 2. WHERE        ← filters rows first
-- 3. GROUP BY     ← then groups remaining rows
-- 4. HAVING       ← filters groups
-- 5. SELECT
-- 6. ORDER BY

SET SQL_SAFE_UPDATES = 0; -- close safe mode in sql

UPDATE emp SET salary = 200000 WHERE city = "NOIDA";
SELECT * FROM emp;

DELETE FROM emp WHERE city = "Ghaziabad";

-- Day 3 - Foreign Key

CREATE TABLE dept (
id INT PRIMARY KEY,
name VARCHAR(20)
);
CREATE TABLE teacher (
id INT PRIMARY KEY,
name VARCHAR(30),
dept_id INT,
FOREIGN KEY (dept_id) REFERENCES dept (id)
ON UPDATE CASCADE -- kuch change karne prr baki jagah bhi change ho 
ON DELETE CASCADE
);

INSERT INTO dept VALUES 
(101,"CN"),
(102,"DBMS");

INSERT INTO teacher VALUES 
(101,"Navdesh",101),
(102,"Neha",102);

SELECT * FROM dept;
SELECT * FROM teacher;

UPDATE dept SET id = 121 WHERE id = 102; -- auto update in child when change found in parent

ALTER TABLE teacher 
ADD COLUMN age VARCHAR(10) DEFAULT 30;

ALTER TABLE teacher
MODIFY age INT;

ALTER TABLE teacher
RENAME TO teacher_age; -- rename the table name

ALTER TABLE teacher_age
RENAME TO teacher;

ALTER TABLE teacher 
CHANGE age teacher_age INT; -- change the column name

ALTER TABLE teacher
DROP COLUMN teacher_age;

-- DROP delete table and TRUNCATE delete table data not table

-- UNION gives unique value while UNION ALL gives duplicate values also 

-- INNER JOIN, LEFT JOIN, RIGHT JOIN, JOIN, left exclusive & right exclusive JOIN
-- sub queries
-- views

 

