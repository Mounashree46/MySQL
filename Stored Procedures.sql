-- STORED PROCEDURES
-- way to save sql code, can be reused over and over again
-- we can call stored procedure and it is going to execute all the code that you wrote within that stored procedure
-- Helps to store complex queries, simplifies repetitive code and enhances performance.

-- Creating basic procedures

CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >= 50000
;

-- Calling procedure
CALL large_salaries()

-- if we tried to add another query to this stored procedure it wouldn't work. It's a separate query:

CREATE PROCEDURE large_salaries2()
SELECT *
FROM employee_salary
WHERE salary >= 60000;
SELECT *
FROM employee_salary
WHERE salary >= 50000;

CALL large_salaries2();


-- Best practice is to use a delimiter and a Begin and End to really control what's in the stored procedure
-- the delimiter is what separates the queries by default, we can change this to something like two $$
-- When we change this delimiter it now reads in everything as one whole unit or query instead of stopping
-- after the first semi colon

DELIMITER $$
CREATE PROCEDURE large_salaries1()
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary >= 60000;
	SELECT *
	FROM employee_salary
	WHERE salary >= 50000;
END $$
DELIMITER ;

CALL large_salaries1();

-- as you can see we have 2 outputs which are the 2 queries we had in our stored procedure


-- we can also create a stored procedure by right clicking on Stored Procedures and creating one:

-- it's going to drop the procedure if it already exists.

USE `parks_and_recreation`;
DROP procedure IF EXISTS `large_salaries3`;
-- it automatically adds the dilimiter for us
DELIMITER $$
CREATE PROCEDURE large_salaries3()
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary >= 60000;
	SELECT *
	FROM employee_salary
	WHERE salary >= 50000;
END $$

DELIMITER ;

-- and changes it back at the end
CALL large_salaries3();


-- We can also parameters
-- Parameters are variables that are passed as an input into a stored procedure

DELIMITER $$
CREATE PROCEDURE less_salary(p_employee_id INT)
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary <= 30000
    AND p_employee_id = employee_id;
END $$
DELIMITER ;


 CALL less_salary(4);
 
 


