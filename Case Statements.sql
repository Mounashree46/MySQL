-- CASE STATEMENTS

-- A Case Statement allows you to add logic to your Select Statement, sort of like an if else statement in other programming languages or even things like Excel

SELECT first_name, 
last_name,
age,
CASE
	WHEN age <= 30 THEN 'Young'
	WHEN age BETWEEN 30 and 50 THEN 'Old'
	WHEN age >=50 THEN 'On deaths door'
END AS Age_Bracket
FROM
employee_demographics;


-- pay increase and bonus
-- salary < 50000 5%
-- salary > 50000 7%
-- finance department 10%

SELECT first_name,
last_name,
salary,
CASE
	WHEN salary < 50000 THEN salary * 1.05
    WHEN salary >= 50000 THEN salary * 1.07
END AS new_salary
FROM employee_salary;


SELECT first_name,
last_name,
salary,
CASE
	WHEN dept_id = 6 THEN salary * .10
END AS Bonus
FROM employee_salary
;