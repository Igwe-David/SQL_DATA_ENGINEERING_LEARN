SELECT LENGTH('SQL');

SELECT LOWER('SQL');

SELECT UPPER('sql');

SELECT LEFT('SQL', 2);

SELECT RIGHT('SQL',2);

SELECT SUBSTRING('SQL',2,1);

SELECT SUBSTRING('SQL',2,2);

SELECT CONCAT('SQL'|| '-' || 'Functions');

SELECT TRIM(' SQL');

SELECT REPLACE('SQL', 'SQL', 'STRUCTURED QUERY LANGUAGE');

SELECT REGEXP_REPLACE('data.nerd@gmail.com', '^.*(@)', '\1');

--Final Example - Cleanup this using Text functions
WITH title_lower AS (
    SELECT
        job_title_short,
        job_title,
        LOWER(TRIM(job_title)) AS job_title_clean
    FROM job_postings_fact
)

SELECT 
    job_title_short, 
    CASE 
        WHEN job_title_clean LIKE '%data%' 
             AND job_title_clean LIKE '%analyst%' 
            THEN 'Data Analyst'

        WHEN job_title_clean LIKE '%data%'
             AND job_title_clean LIKE '%scientist%'  
            THEN 'Data Scientist'

        WHEN job_title_clean LIKE '%data%' 
             AND job_title_clean LIKE '%engineer%' 
            THEN 'Data Engineer'

        ELSE 'Other'
    END AS job_title_category

FROM title_lower 

ORDER BY RANDOM()

LIMIT 30;

SELECT NULLIF(10, 10);

SELECT NULLIF(10, 20);

SELECT NULLIF(5+5, 10);

SELECT
    salary_year_avg,
    salary_hour_avg
FROM
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;

SELECT COALESCE(0, 1, 2);

--Use case for COALESCE
SELECT
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080)
FROM
    job_postings_fact
WHERE salary_hour_avg IS NOT NULL OR salary_year_avg IS NOT NULL
LIMIT 10;

-- Final Example - Simplify with Coalesce
--Converted this QUERY
WITH salaries AS (
    SELECT
        job_title_short,
        salary_year_avg,
        salary_hour_avg,
        CASE
            WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
            WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg * 2080
            ELSE NULL
        END AS standardized_salary
    FROM job_postings_fact
)
SELECT
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
    standardized_salary,
    CASE
        WHEN standardized_salary IS NULL THEN 'Missing'
        WHEN standardized_salary < 75000 THEN 'Low'
        WHEN standardized_salary < 150000 THEN 'Mid'
        ELSE 'High'
    END AS salary_bucket
FROM salaries
ORDER BY standardized_salary DESC;

--To this
SELECT
    job_title_short,
    salary_year_avg,
    salary_hour_avg,
    COALESCE(salary_year_avg, salary_hour_avg * 2080) AS standardized_salary,
    CASE
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) IS NULL THEN 'Missing'
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 75000 THEN 'Low'
        WHEN COALESCE(salary_year_avg, salary_hour_avg * 2080) < 150000 THEN 'Mid'
        ELSE 'High'
    END AS salary_bucket
FROM job_postings_fact
ORDER BY standardized_salary DESC;