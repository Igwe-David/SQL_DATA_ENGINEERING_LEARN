WITH salaries AS (
    SELECT 
        job_title_short,
        salary_hour_avg,
        salary_year_avg,
        job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York' AS posted_date,
        CASE
            WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
            WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg*2000
        END AS standardized_salary
    FROM 
        job_postings_fact
   
), prepared_job_postings AS (
  SELECT 
      DATE_TRUNC('month', posted_date) AS month,
      EXTRACT(HOUR FROM posted_date) AS posting_hour,  
      CASE
        WHEN standardized_salary IS NULL THEN 'Missing'
        WHEN standardized_salary < 75000 THEN 'Low'
        WHEN standardized_salary < 150000 THEN 'Medium'
        WHEN standardized_salary >= 150000 THEN 'High'
        END AS salary_category
 FROM salaries
  WHERE job_title_short = 'Data Engineer' AND EXTRACT(YEAR FROM posted_date ) = 2024
)
SELECT 
  month,
  posting_hour,
  salary_category,
  COUNT(*) AS job_count
FROM prepared_job_postings
GROUP BY 
 month,
 posting_hour,
 salary_category
ORDER BY 
month,
posting_hour,
salary_category;


