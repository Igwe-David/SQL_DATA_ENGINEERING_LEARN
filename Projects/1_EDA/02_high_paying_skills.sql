/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities
*/

SELECT 
    s.skills,
   ROUND( MEDIAN(j.salary_year_avg), 0) AS median_salary,
    COUNT (*) as occurence_count
FROM job_postings_fact AS j

JOIN skills_job_dim AS sj ON j.job_id = sj.job_id

JOIN skills_dim AS s ON sj.skill_id = s.skill_id
WHERE 
    j.job_title_short = 'Data Engineer'
    AND 
    j.job_work_from_home = True
    AND
    salary_year_avg IS NOT NULL
GROUP BY 
    s.skills
HAVING
    COUNT (*) > 100
ORDER BY
    median_salary DESC,
    occurence_count DESC
LIMIT 10
; 
