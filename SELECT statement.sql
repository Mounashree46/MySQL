#SELECT STATEMENT
#used to retrieve data from table

#To display all rows and columns in a table
SELECT *
FROM
employee_demographics;

#To display specific columns
SELECT
first_name,
last_name,
birth_date
FROM
employee_demographics;

#To Perform math operations
SELECT
age,
age+10
FROM
employee_demographics;

#PEMDAS
#PEMDAS is the order of operatins for arithmetic or math within mysql this stands for
#parenthesis,exponents, multiplication, division, addition, and subtraction.

SELECT
first_name,
last_name,
birth_date,
age,
(age+10)*10+10
FROM
employee_demographics;

#DISTINCT - Selects only unique values withing a column 
SELECT 
DISTINCT gender
FROM
employee_demographics;
