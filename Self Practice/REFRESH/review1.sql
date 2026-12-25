SELECT 
    job_id,
    job_title,
    job_country,
    salary_year_avg,
    job_posted_date
FROM job_postings_fact
WHERE 
    job_title_short = 'Data Engineer' AND 
    salary_year_avg IS NOT NULL AND  
    EXTRACT(YEAR FROM job_posted_date) = 2024 AND
    job_work_from_home IS TRUE AND 
    job_country = 'United States'
ORDER BY salary_year_avg DESC
LIMIT 20;





WITH job_stats AS (
    SELECT
        job_title_short,
        COUNT(salary_year_avg) AS posting_count,
        MEDIAN(salary_year_avg) AS median_salary
    FROM job_postings_fact
    GROUP BY job_title_short
    HAVING COUNT(salary_year_avg) >= 100
),

overall_stats AS (
    SELECT
        MEDIAN(salary_year_avg) AS overall_median
    FROM job_postings_fact
)

SELECT
    job_title_short,
    posting_count,
    median_salary,
    overall_median,
    median_salary - overall_median AS gap_difference
FROM job_stats
CROSS JOIN overall_stats
WHERE median_salary > overall_median
ORDER BY gap_difference DESC;


