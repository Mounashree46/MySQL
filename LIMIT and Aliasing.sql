-- LIMIT AND Aliasing (AS)
-- LIMIT is used to limit the number of rows to display

SELECT *
FROM employee_demographics
LIMIT 3;

-- Can be combined with ORDER BY
SELECT *
FROM employee_demographics
ORDER BY first_name
LIMIT 3;

-- now there is an additional paramater in limit which we can access using a comma that specifies the starting place
SELECT *
FROM employee_demographics
ORDER BY first_name;

SELECT *
FROM employee_demographics
ORDER BY first_name
LIMIT 3,2;

-- this now says start at position 3 and take 2 rows after that

-- We can also use like this to select the 3rd oldest person
SELECT first_name, age
FROM employee_demographics
ORDER BY age DESC
LIMIT 2,1;


-- Aliasing (AS)
-- Aliasing is used to change the name of the column
-- It can also be used in joins.

-- we can use the keyword AS to specify we are using an Alias
SELECT gender, AVG(age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40;

-- Note : In HAVING instead of using aggregated function we can directly use alias column name.

SELECT gender, AVG(age) avg_age  -- without keyword (AS) also we can write like this
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40;

