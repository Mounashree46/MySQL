#WHERE Clause statement
#It is used to filter records based on condition(rows of data)

#comparison operators
#greater than >
SELECT *
FROM
employee_salary
WHERE salary > 50000;


#greater than equal to
SELECT *
FROM
employee_salary
WHERE salary >= 50000;


#equal to 
SELECT *
FROM
employee_demographics
WHERE gender = 'Female';

#not equal to
SELECT *
FROM
employee_demographics
WHERE gender != 'Female';


#where clause can also be used with date value
SELECT *
FROM
employee_demographics
WHERE birth_date > '1985-01-01';


#Logical operators can also be used
#AND operator
SELECT *
FROM
employee_demographics
WHERE birth_date > '1985-01-01'
AND gender = 'Male';

#OR operator
SELECT *
FROM
employee_demographics
WHERE birth_date > '1985-01-01'
OR gender = 'Male';

#NOT operator
SELECT *
FROM
employee_demographics
WHERE birth_date > '1985-01-01'
OR NOT gender = 'Male';

#To select specific record
SELECT *
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age = 44) OR age>55;

#LIKE STATEMENT
#Search for a pattern

-- two special characters a % and a _

-- % means anything
#name that starts with a 
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a%';


SELECT *
FROM employee_demographics
WHERE first_name LIKE '%a%';

-- _ means a specific value
#names that exactly should have 2 letters after a
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__';


SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a__%';


SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___';



