/*
Question: What are the most in demand skills for data engineers?
-Identify the top 10 in-demand skills for data engineers
-Why? Retrieves the top 10 skills with the highest demand in the remote job market,
providing insights into the most valuable skills for data engineers seeking  work
*/



SELECT 
    s.skills,
    COUNT (*) as occurence_count
FROM job_postings_fact AS j

JOIN skills_job_dim AS sj ON j.job_id = sj.job_id

JOIN skills_dim AS s ON sj.skill_id = s.skill_id
WHERE 
    j.job_title_short = 'Data Engineer'
    -- AND j.job_location = 'Nigeria'
    AND 
    j.job_work_from_home = True
GROUP BY 
    s.skills
ORDER BY
    occurence_count DESC
LIMIT 10
; 