-- HAVING VS WHERE
-- HAVING is used to filter aggregated fns
-- WHERE is used to filter rows
-- NOTE : Aggregated function occurs only after GROUP BY groups the records together.

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender;

-- trying to filter using where clause
SELECT gender, AVG(age)
FROM employee_demographics
WHERE AVG(age) > 40
GROUP BY gender;

-- this doesn't work because of order of operations. On the backend WHERE comes before the GROUP BY. So you can't filter on data that hasn't been grouped yet
-- this is why Having was created

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
HAVING AVG(age) > 40;


-- NOTE : HAVING comes right after group by.

-- Lets see example where we can use both WHERE AND HAVING
SELECT occupation,AVG(salary)
FROM employee_salary
WHERE occupation LIKE '%manager%'
GROUP BY occupation
HAVING AVG(salary) > 75000;



