-- ============================================================
-- SQL PROJECT: DATA CLEANING
-- Dataset: Layoffs 2022
-- Source: https://www.kaggle.com/datasets/swaptr/layoffs-2022
-- Tool: MySQL Workbench
-- ============================================================


-- ============================================================
-- STEP 1: CREATE A STAGING TABLE
-- ============================================================

-- View the original raw dataset.

SELECT *
FROM layoffs;


-- Keep the original raw table unchanged.
-- Create a separate staging table with the same structure.

CREATE TABLE layoffs_staging
LIKE layoffs;


-- Verify the newly created staging table.

SELECT *
FROM layoffs_staging;


-- Copy all records from the original table into the staging table.

INSERT layoffs_staging
SELECT *
FROM layoffs;



-- ============================================================
-- DATA CLEANING PROCESS
-- ============================================================

-- The data cleaning process generally involves the following steps:
-- 1. Identify and remove duplicate records.
-- 2. Standardize data and correct inconsistencies.
-- 3. Identify and handle NULL and missing values.
-- 4. Remove unnecessary rows and columns.



-- ============================================================
-- STEP 2: REMOVE DUPLICATE RECORDS
-- ============================================================

-- First, view all records in the staging table.

SELECT *
FROM layoffs_staging;


-- Identify potential duplicate records using ROW_NUMBER().
-- PARTITION BY groups records based on the selected columns.
-- ROW_NUMBER() assigns a sequential number to each record within a group.

SELECT *,
ROW_NUMBER() OVER(PARTITION BY
company, industry, total_laid_off, percentage_laid_off, `date`) AS row_num
FROM layoffs_staging;


-- Use a CTE to identify duplicate records.
-- Records with row_num greater than 1 are considered duplicates
-- based on the selected columns.

WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY
company, location, industry, total_laid_off, percentage_laid_off, `date`, stage,
country, funds_raised_millions) AS row_num
FROM layoffs_staging
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;


-- Check the records for Casper to verify potential duplicates.

SELECT *
FROM layoffs_staging
WHERE company = 'Casper';


-- Attempt to delete duplicate records using a CTE.

WITH duplicate_cte AS
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY
company, location, industry, total_laid_off, percentage_laid_off, `date`, stage,
country, funds_raised_millions) AS row_num
FROM layoffs_staging
)
DELETE
FROM duplicate_cte
WHERE row_num > 1;


-- Create a second staging table with an additional row_num column.
-- This column will help identify and remove duplicate records.

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` double DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


-- Check for duplicate records in the second staging table.

SELECT *
FROM layoffs_staging2
WHERE row_num > 1;


-- Insert records into the second staging table.
-- Use ROW_NUMBER() to identify duplicate records.

INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(PARTITION BY
company, location, industry, total_laid_off, percentage_laid_off, `date`, stage,
country, funds_raised_millions) AS row_num
FROM layoffs_staging;


-- Remove duplicate records.
-- Keep the first occurrence and delete records where row_num is greater than 1.

DELETE
FROM layoffs_staging2
WHERE row_num > 1;


-- Verify the records after removing duplicates.

SELECT *
FROM layoffs_staging2;



-- ============================================================
-- STEP 3: STANDARDIZE THE DATA
-- ============================================================

-- Remove unwanted leading and trailing spaces from company names.
-- TRIM() removes spaces from both ends of a string.

SELECT company, TRIM(company)
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET company = TRIM(company);


-- Standardize industry names.
-- Identify industry values beginning with 'Crypto'.

SELECT *
FROM layoffs_staging2
WHERE industry LIKE 'Crypto%';


-- Replace all industry values beginning with 'Crypto' with 'Crypto'.

UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';


-- Check all unique industry values after standardization.

SELECT DISTINCT(industry)
FROM layoffs_staging2;


-- Check all unique country values.

SELECT DISTINCT country
FROM layoffs_staging2
ORDER BY 1;


-- Remove unwanted trailing periods from country names.
-- TRIM(TRAILING) removes the specified character from the end of a string.

SELECT DISTINCT country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging2
;


-- Standardize United States country names by removing trailing periods.

UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';


-- Review the updated dataset.

SELECT *
FROM
layoffs_staging2;


-- Convert date values from text format into a standard DATE format.
-- STR_TO_DATE() converts strings into date values.
-- The format '%m/%d/%Y' represents Month/Day/Year.

SELECT `date`,
STR_TO_DATE(`date`,'%m/%d/%Y')
FROM layoffs_staging2;


-- Update the date column with the converted date values.

UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`,'%m/%d/%Y');


-- Verify the converted date values.

SELECT `date`
FROM layoffs_staging2;


-- Change the date column data type from TEXT to DATE.

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;



-- ============================================================
-- STEP 4: IDENTIFY AND HANDLE NULL VALUES
-- ============================================================

-- Identify records where both total_laid_off and percentage_laid_off are NULL.
-- These records do not contain information about the layoff figures.

SELECT *
FROM
layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;


-- Identify records where the industry column contains NULL or empty values.

SELECT *
FROM
layoffs_staging2
WHERE industry IS NULL
OR industry = '';


-- Check Airbnb records to investigate missing industry values.

SELECT *
FROM layoffs_staging2
WHERE company = 'Airbnb';


-- Use a self-join to compare industry values between matching records.
-- Identify records where one industry value is missing
-- but another matching record contains an industry value.

SELECT t1.industry,t2.industry
FROM layoffs_staging2 t1
JOIN  layoffs_staging2 t2
	ON t1.company = t2.company
	AND t1.location = t2.location
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL;


-- Populate missing industry values using available industry information
-- from matching company records.

UPDATE layoffs_staging2 t1
JOIN  layoffs_staging2 t2
	ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;


-- Convert empty industry strings into NULL values.

UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';


-- Check records for companies beginning with 'Bally'.

SELECT *
FROM layoffs_staging2
WHERE company LIKE 'Bally%';


-- Review the complete staging table after handling missing values.

SELECT *
FROM layoffs_staging2;


-- Recheck records where both layoff-related columns are NULL.

SELECT *
FROM
layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;



-- ============================================================
-- STEP 5: REMOVE UNNECESSARY DATA
-- ============================================================

-- Delete records where both total_laid_off and percentage_laid_off are NULL.
-- These records do not provide useful information for layoff analysis.

DELETE FROM
layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;


-- Verify the dataset after removing unnecessary records.

SELECT *
FROM layoffs_staging2;


-- Remove the temporary row_num column.
-- This column was used only for identifying and removing duplicates.

ALTER TABLE layoffs_staging2
DROP COLUMN row_num;


-- ============================================================
-- END OF DATA CLEANING PROJECT
-- ============================================================
