-- Sub queries
-- Query within another query

-- lets say if we want to look all the details of employee whose department id is 1
-- here department id is from employee_salary table
-- lets see how we can do it

SELECT *
FROM employee_demographics
where employee_id IN
					(SELECT employee_id
                    FROM employee_salary
                    WHERE dept_id =1)
;

-- Note : Inner select query should have only one column

-- Let's say we want to look at the salaries and compare them to the average salary
SELECT first_name,
salary,
	(SELECT AVG(salary)
     FROM employee_salary
     )
FROM employee_salary
;

-- We can also use it in the FROM Statement
SELECT gender, AVG(max_age)
FROM (SELECT gender , 
AVG(age) AS avg_age,
MIN(age) AS min_age,
MAX(age) AS max_age,
COUNT(age) 
FROM employee_demographics
GROUP BY gender) AS Agg_table
GROUP BY gender
;
