#GROUP BY
-- Group by groups together rows with the same values in specified columns
-- It also allows running aggregated functions on them.

-- when you use group by  you have to have the same columns you're grouping on in the group by statement

SELECT gender
FROM
employee_demographics
GROUP BY gender;



-- if we are selecting different column other than column that we are grouping, it throws an error.
SELECT first_name
FROM 
employee_demographics
GROUP BY gender;

SELECT occupation
FROM employee_salary
GROUP BY occupation
;

-- notice there is only one office manager row


-- when we group by 2 columns we now have a row for both occupation and salary because salary is different
SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary;

-- NOTE : We can also use two columns in group by.

-- we can also perform aggregated functions when we use group by 
SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
;

SELECT gender, AVG(age), COUNT(age), MAX(age), MIN(age)
FROM employee_demographics
GROUP BY gender
;


-- ORDER BY CLAUSE
-- ORDER BY sorts the result set in either descending or ascending order.
#The ORDER BY keyword sorts the records in ascending order by default. To sort the records in descending order, use the DESC keyword.

SELECT *
FROM employee_demographics
ORDER BY first_name;

-- change the order to descending
SELECT *
FROM employee_demographics
ORDER BY first_name DESC;


-- #Now we can also do multiple columns like this:
SELECT *
FROM employee_demographics
ORDER BY gender,age;


SELECT *
FROM employee_demographics
ORDER BY gender , age DESC;


SELECT *
FROM employee_demographics
ORDER BY age DESC,gender DESC;

