-- CTE'S -> COMMON TABLE EXPRESSIONS
-- Allows you to define sub query block that you can then reference withing the main query.
-- It is particularly useful for recursive queries or queries that require referencing a higher level

-- WITH -> keyword to define CTE, Then we say as and within the parenthesis we build our subquery/table we want

WITH CTE_example AS
(
SELECT gender, SUM(salary) sum_sal, AVG(salary) avg_sal, MIN(salary) min_sal, MAX(salary) max_sal, COUNT(salary) count_sal
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
-- directly after using it we can query the CTE
SELECT 
AVG(avg_sal)
FROM CTE_example
;


-- MULTIPLE CTE'S can be created
WITH cte_example as
(
SELECT employee_id,gender, birth_date
FROM employee_demographics
WHERE birth_date > '1985-01-01'
),
CTE_example2 AS
(
SELECT employee_id, salary
FROM employee_salary
WHERE salary >= 50000
)

-- Now if we change this a bit, we can join these two CTEs together
SELECT *
FROM cte_example
JOIN CTE_example2
	on cte_example.employee_id = CTE_example2.employee_id
;

-- Aliasing CTE columns
WITH CTE_example (gender, sum_salary, average_salary, min_salary, max_salary, count_salary) AS
(
SELECT gender, SUM(salary) , AVG(salary) , MIN(salary) , MAX(salary) , COUNT(salary) 
FROM employee_demographics dem
JOIN employee_salary sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)

-- notice here I have to use back ticks to specify the table names  - without them it doesn't work
SELECT gender, ROUND(AVG(sum_salary/count_salary),2)
FROM CTE_Example
GROUP BY gender;

