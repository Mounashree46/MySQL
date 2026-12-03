-- JOINS
-- Joins allows you to combine two or more tables if they have common column.
-- doesn't mean they need the same column name, but the data in it are the same and can be used to join the tables together
-- Types - inner join, outer joins, self join

-- 1. Inner join
-- Return rows that are same in both column from both tables.

SELECT *
FROM employee_demographics dem
INNER JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
;

-- notice Ron Swanson isn't in the results? This is because he doesn't have an employee id in the demographics table. He refused to give his birth date or age or gender

-- 2. Outer Joins
-- Types - Left outer join and right outer join

-- LEFT OUTER JOIN
-- Returns all rows from left table and only matching rows from right table.

SELECT *
FROM employee_salary sal
LEFT JOIN employee_demographics dem
	ON sal.employee_id = dem.employee_id
;

-- so you'll notice we have everything from the left table or the salary table. Even though there is no match to ron swanson. 
-- Since there is not match on the right table it's just all Nulls


-- if we just switch this to a right join it basically just looks like an inner join
-- that's because we are taking everything from the demographics table and only matches from the left or salary table. Since they have all the matches

-- RIGHT OUTER JOIN
-- Returns all rows from right table and only matching rows from left table


SELECT *
FROM employee_salary sal
RIGHT JOIN employee_demographics dem
	ON sal.employee_id = dem.employee_id
;

-- SELF JOIN
-- Tie the table to itself

-- case study
-- what we could do is a secret santa so the person with the higher ID is the person's secret santa

SELECT *
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id = emp2.employee_id
;

-- now let's change it to give them their secret santa
SELECT *
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id + 1 = emp2.employee_id
;


SELECT emp1.employee_id AS emp_santa,
emp1.first_name AS first_name_santa,
emp1.last_name AS last_name_santa,
emp2.employee_id AS emp_name,
emp2.first_name AS first_name_emp,
emp2.last_name AS last_name_emp
FROM employee_salary emp1
JOIN employee_salary emp2
	ON emp1.employee_id + 1 = emp2.employee_id
;

-- So leslie is Ron's secret santa and so on -- Mark Brandanowitz didn't get a secret santa, but he doesn't deserve one because he broke Ann's heart so it's all good


-- Joining multiple tables together
-- Joining one table to another table to another table

SELECT *
FROM parks_departments;

SELECT *
FROM employee_demographics dem
JOIN employee_salary sal
	on dem.employee_id = sal.employee_id
JOIN parks_departments pd
	ON sal.dept_id = pd.department_id
;


-- now notice when we did that, since it's an inner join it got rid of andy because he wasn't a part of any department

-- if we do a left join we would still include him because we are taking everything from the left table which is the salary table in this instance

SELECT *
FROM employee_demographics dem
JOIN employee_salary sal
	on dem.employee_id = sal.employee_id
LEFT JOIN parks_departments pd
	ON sal.dept_id = pd.department_id
;
