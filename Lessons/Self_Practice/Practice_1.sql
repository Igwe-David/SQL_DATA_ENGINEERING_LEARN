WITH salaries AS (
    SELECT 
        job_title_short,
        salary_hour_avg,
        salary_year_avg,
        job_posted_date,
        CASE
            WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
            WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg*2000
        END AS standardized_salary
    FROM 
        job_postings_fact
)
SELECT 
    DATE_TRUNC('month', job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') AS month,
    EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') AS posting_hour,
CASE
   WHEN standardized_salary IS NULL THEN 'Missing'
   WHEN standardized_salary < 75000 THEN 'Low'
   WHEN standardized_salary < 150000 THEN 'Medium'
   WHEN standardized_salary >= 150000 THEN 'High'
END AS salary_category,
COUNT(*) AS job_count
FROM salaries
WHERE job_title_short = 'Data Engineer' AND EXTRACT(YEAR FROM job_posted_date ) = 2024

GROUP BY 
  DATE_TRUNC('month', job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') ,
 EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York'),
CASE
   WHEN standardized_salary IS NULL THEN 'Missing'
   WHEN standardized_salary < 75000 THEN 'Low'
   WHEN standardized_salary < 150000 THEN 'Medium'
   WHEN standardized_salary >= 150000 THEN 'High'
END
ORDER BY posting_hour;