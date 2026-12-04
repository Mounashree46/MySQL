-- STRING functions
-- built - in functions within mysql that help us use strings and work with strings differently.

-- 1.LENGTH
-- return length of each value

SELECT first_name, LENGTH(first_name)
FROM employee_demographics;

-- 2. UPPER
-- converts characters into upper case

SELECT first_name, UPPER(first_name)
FROM employee_demographics;

-- 3. lOWER
-- converts characters into lower case

SELECT first_name, LOWER(first_name)
FROM employee_demographics;

-- 4. TRIM
-- removes whitespaces

SELECT TRIM('        SKY            ');

-- LTRIM
-- Removes whitespace on the left side

SELECT LTRIM('        SKY            ');

-- RTRIM
-- Removes whitespace on the right side

SELECT RTRIM('        SKY            ');

-- 5. SUBSTRING
-- Extracts part of a string

-- #Now we have Left. Left is going to allow us to take a certain amount of strings from the left hand side.

SELECT first_name,
LEFT(first_name,4)
FROM employee_demographics;

#Right is basically the opposite - taking it starting from the right side
SELECT first_name,
RIGHT(first_name,4)
FROM employee_demographics;

#Substring allows you to specify a starting point and how many characters you want so you can take characters from anywhere in the string. 
SELECT first_name,
SUBSTRING(first_name,3,2)
FROM employee_demographics;

SELECT birth_date,
SUBSTRING(birth_date,6,2) AS Birth_month
FROM employee_demographics;

-- 6.REPLACE
-- Replace specific characters with different character.

SELECT first_name, REPLACE(first_name,'a','z')
FROM employee_demographics;

-- 7.LOCATE

SELECT LOCATE('x','alexander');

SELECT first_name, LOCATE('An',first_name)
FROM employee_demographics;

-- 8. CONCAT()
-- Combines multiple strings into one

SELECT first_name,
last_name,
CONCAT(first_name,'  ',last_name) AS 'Full Name'
FROM employee_demographics;


