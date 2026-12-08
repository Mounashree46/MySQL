-- Triggers and Events


-- TRIGGER
-- a Trigger is a block of code that executes automatically executes when an event takes place in a table.

-- for example we have these 2 tables, invoice and payments - when a client makes a payment we want it to update the invoice field "total paid"
-- to reflect that the client has indeed paid their invoice

DELIMITER $$
CREATE TRIGGER employee_insert
 -- we can also do BEFORE
		AFTER INSERT ON employee_salary
            -- now this means this trigger gets activated for each row that is inserted. 
        FOR EACH ROW
BEGIN
	INSERT INTO employee_demographics(employee_id, first_name, last_name)
    VALUES(new.employee_id, new.first_name, new.last_name);
END $$
DELIMITER ;

-- so let's put the values that we want to insert
INSERT INTO employee_salary
VALUES(13, 'alia', 'kapoor', 'ceo', 2000000, NULL)
;


SELECT *
FROM employee_salary
;

SELECT *
FROM employee_demographics;

DELETE FROM employee_salary
WHERE employee_id = 13;

-- Events
-- Event takes place when it is scheduled

-- This really helps with automation in MySQL

-- let's say Parks and Rec has a policy that anyone over the age of 60 is immediately retired with lifetime pay
-- All we have to do is delete them from the demographics table

DELIMITER $$
CREATE EVENT delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO BEGIN
		DELETE
        FROM employee_demographics
        WHERE age > 60;
	END $$
DELIMITER ;


SELECT * 
FROM employee_demographics;

SHOW VARIABLES LIKE 'event%';