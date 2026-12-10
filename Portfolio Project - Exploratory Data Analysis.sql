-- ============================================================
-- SQL PROJECT 2: EXPLORATORY DATA ANALYSIS (EDA)
-- Dataset: Layoffs 2022
-- Source: https://www.kaggle.com/datasets/swaptr/layoffs-2022
-- Tool: MySQL Workbench
-- ============================================================


-- ============================================================
-- STEP 1: UNDERSTANDING THE CLEANED DATASET
-- ============================================================

-- Retrieve all records from the cleaned staging table
-- to understand the dataset before performing analysis.

SELECT *
FROM
layoffs_staging2;


-- ============================================================
-- STEP 2: IDENTIFYING OVERALL LAYOFF STATISTICS
-- ============================================================

-- Find the maximum number of employees laid off
-- and the maximum percentage of employees laid off.

SELECT MAX(total_laid_off), MAX(percentage_laid_off)
FROM
layoffs_staging2;


-- Identify companies that laid off 100% of their workforce.
-- Sort the results by funds raised in descending order
-- to identify companies with the highest funding.

SELECT *
FROM
layoffs_staging2
WHERE percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;


-- ============================================================
-- STEP 3: ANALYZING LAYOFFS BY COMPANY
-- ============================================================

-- Calculate the total number of employees laid off by each company.
-- Group the records by company and sort them
-- to identify companies with the highest layoffs.

SELECT company, SUM(total_laid_off)
FROM
layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;


-- ============================================================
-- STEP 4: IDENTIFYING THE DATE RANGE
-- ============================================================

-- Find the earliest and latest dates in the dataset
-- to understand the overall period covered by the layoffs data.

SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2;


-- ============================================================
-- STEP 5: ANALYZING LAYOFFS BY INDUSTRY
-- ============================================================

-- Calculate the total number of layoffs in each industry.
-- Sort the results in descending order to identify
-- the industries most affected by layoffs.

SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC;


-- ============================================================
-- STEP 6: ANALYZING LAYOFFS BY COUNTRY
-- ============================================================

-- Retrieve the cleaned dataset for further analysis.

SELECT *
FROM layoffs_staging2;


-- Calculate the total number of layoffs in each country.
-- Identify which countries experienced the highest number of layoffs.

SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;


-- ============================================================
-- STEP 7: ANALYZING LAYOFFS BY DATE
-- ============================================================

-- Calculate the total number of layoffs for each individual date.
-- Sort the results by date in descending order.

SELECT `date`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY `date`
ORDER BY 1 DESC;


-- ============================================================
-- STEP 8: ANALYZING YEARLY LAYOFF TRENDS
-- ============================================================

-- Extract the year from the date column.
-- Calculate the total layoffs for each year
-- to identify yearly trends.

SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1 DESC;


-- ============================================================
-- STEP 9: ANALYZING LAYOFFS BY COMPANY STAGE
-- ============================================================

-- Calculate the total number of layoffs for each company funding stage.
-- Identify which stages experienced the highest layoffs.

SELECT stage, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY stage
ORDER BY 2 DESC;


-- ============================================================
-- STEP 10: ANALYZING AVERAGE LAYOFF PERCENTAGE BY COMPANY
-- ============================================================

-- Calculate the average percentage of employees laid off
-- by each company.
-- Sort the results to identify companies with the highest
-- average layoff percentages.

SELECT company, AVG(percentage_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;


-- ============================================================
-- STEP 11: ANALYZING MONTHLY LAYOFF TRENDS
-- ============================================================

-- Extract the year and month from the date column using SUBSTRING().
-- Calculate the total number of layoffs for each month.
-- Exclude records with NULL dates.
-- Sort the results in chronological order.

SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC ;


-- ============================================================
-- STEP 12: CALCULATING THE ROLLING TOTAL OF LAYOFFS
-- ============================================================

-- Use a Common Table Expression (CTE) to calculate monthly layoffs.
-- The first CTE groups the total layoffs by month.
-- The outer query uses a window function to calculate
-- the cumulative number of layoffs over time.
-- This helps understand how layoffs accumulated month by month.

WITH Rolling_Total AS
(
SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
)
SELECT `MONTH`,total_off
, SUM(total_off) OVER(ORDER BY `MONTH`) As rolling_total
FROM Rolling_Total
;


-- ============================================================
-- STEP 13: IDENTIFYING TOP COMPANIES BY TOTAL LAYOFFS
-- ============================================================

-- Calculate the total number of employees laid off by each company.
-- Sort the results in descending order
-- to identify companies with the highest overall layoffs.

SELECT company, SUM(total_laid_off)
FROM
layoffs_staging2
GROUP BY company
ORDER BY 2 DESC;


-- ============================================================
-- STEP 14: ANALYZING COMPANY LAYOFFS YEAR BY YEAR
-- ============================================================

-- Calculate the total number of layoffs for each company in each year.
-- Group the results by company and year.
-- Sort the results by total layoffs in descending order.

SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM
layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY 3 DESC;


-- ============================================================
-- STEP 15: IDENTIFYING THE TOP 5 COMPANIES WITH THE HIGHEST LAYOFFS
-- ============================================================

-- First CTE:
-- Calculate the total number of layoffs for each company in each year.
-- Store the results in the Company_Year CTE.

WITH Company_Year (company, years, total_laid_off) AS
(

SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM
layoffs_staging2
GROUP BY company, YEAR(`date`)
),

-- Second CTE:
-- Use DENSE_RANK() to rank companies based on total layoffs
-- within each year.
-- PARTITION BY years creates a separate ranking for each year.
-- ORDER BY total_laid_off DESC ranks companies from highest to lowest.
-- Exclude records where the year is NULL.

Company_Year_Rank AS
(SELECT *, DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS Ranking
FROM Company_Year
WHERE years IS NOT NULL
)

-- Retrieve the top 5 ranked companies for each year.
-- DENSE_RANK() ensures that companies with the same layoff totals
-- receive the same ranking.

SELECT *
FROM Company_Year_Rank
WHERE Ranking <= 5
;


-- ============================================================
-- END OF EXPLORATORY DATA ANALYSIS PROJECT
-- ============================================================