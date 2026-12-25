-- FIRST ATTEMPT
WITH salaries AS ( 
    SELECT 
      job_title_short, 
      salary_hour_avg, 
      salary_year_avg, 
      CASE 
        WHEN salary_year_avg IS NOT NULL THEN salary_year_avg 
        WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg*2000 
        END AS standardized_salary FROM job_postings_fact ), 
  SELECT *, 
     EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC+1' AT TIME ZONE 'America/New York') AS hour, 
     DATE_TRUNC('month', job_posted_date) AS trunc_month, 
     CASE 
       WHEN standardized_salary IS NULL THEN 'Missing' 
       WHEN standardized_salary < 75,000 THEN 'Low' 
       WHEN standardized_salary < 150,000 THEN 'Medium' 
       WHEN standardized_salary >= 150,000 THEN 'High' 
       END AS salary_categorization, COUNT(*) AS job_id AS job_count 
  WHERE job_title_short = 'Data Engineer' AND job_posted_date = 2024 
  GROUP BY 
    EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC+1' AT TIME ZONE 'America/New York') AS hour, 
    DATE_TRUNC('month', job_posted_date) AS trunc_month, 
    CASE 
    WHEN standardized_salary IS NULL THEN 'Missing' 
    WHEN standardized_salary < 75,000 THEN 'Low' WHEN standardized_salary < 150,000 THEN 'Medium' 
    WHEN standardized_salary >= 150,000 THEN 'High' 
    END AS salary_categorization, 
    ORDER BY job_posted_hour;