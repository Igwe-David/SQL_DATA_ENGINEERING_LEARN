/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/

SELECT 
    s.skills,
    ROUND(MEDIAN(j.salary_year_avg), 0) AS median_salary,
    COUNT(*) AS occurrence_count,
    ROUND((LN(COUNT(*)) * MEDIAN(j.salary_year_avg)) / 1000000, 2) AS optimal_score
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
JOIN skills_dim AS s ON sj.skill_id = s.skill_id
WHERE 
    j.job_title_short = 'Data Engineer'
    AND j.job_work_from_home = True
    AND j.salary_year_avg IS NOT NULL
GROUP BY 
    s.skills
HAVING
    COUNT(*) >= 100
ORDER BY
    optimal_score DESC
LIMIT 10;