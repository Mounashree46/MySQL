-- UNIONS IN MYSQL
-- Allows you to combine rows together from same or separate tables.
-- Used to combine two or more SELECT queries into a single result set.
-- UNION DISTINCT -> Removes all duplicates
-- UNION ALL -> Doesnt remove duplicates displays all rows.

SELECT first_name, last_name
FROM employee_demographics
UNION 
SELECT occupation, salary
FROM employee_salary
;

#So you can see we basically combined the data together, but not side by side in different columns, but one on top of the other in the same columns
#This obviously is not good since you're mixing data, but it can be done if you want.

SELECT first_name, last_name
FROM employee_demographics
UNION 
SELECT first_name, last_name
FROM employee_salary
;

-- notice it gets rid of duplicates? Union is actually shorthand for Union Distinct

SELECT first_name, last_name
FROM employee_demographics
UNION DISTINCT
SELECT first_name, last_name
FROM employee_salary;


-- we can use UNION ALL to show all values
SELECT first_name, last_name
FROM employee_demographics
UNION ALL
SELECT first_name, last_name
FROM employee_salary
;

-- Real world use case

# The Parks department is trying to cut their budget and wants to identify older employees they can push out and also  high paid employees who they can reduce pay or push out
-- let's create some queries to help with this

SELECT first_name, last_name , 'Old Man' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name, last_name , 'Old Lady' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name, last_name, 'Highly paid employee' AS Label
FROM employee_salary
WHERE salary > 70000
ORDER BY first_name;
