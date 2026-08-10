SELECT 
    job_posted_date,
    job_posted_date::DATE AS date,
    job_posted_date::TIME AS time,
    job_posted_date::TIMESTAMP AS timestamp,
    job_posted_date::TIMESTAMPTZ AS timestampz
FROM job_postings_fact
LIMIT 10;

SELECT 
   DATE_TRUNC('month', job_posted_date)   AS trunc_month,
    COUNT(job_id) AS job_count
FROM job_postings_fact 
WHERE job_title_short = 'Data Engineer' AND
EXTRACT(YEAR FROM job_posted_date) = 2024
GROUP BY
  DATE_TRUNC('month', job_posted_date)
ORDER BY trunc_month;

SELECT
    job_posted_date,
    DATE_TRUNC('year', job_posted_date)    AS trunc_year,
    DATE_TRUNC('quarter', job_posted_date) AS trunc_quarter,
    DATE_TRUNC('month', job_posted_date)   AS trunc_month,
    DATE_TRUNC('week', job_posted_date)    AS trunc_week,
    DATE_TRUNC('day', job_posted_date)     AS trunc_day,
    DATE_TRUNC('hour', job_posted_date)    AS trunc_hour
FROM job_postings_fact
LIMIT 10;

SELECT
    '2026-01-01 00:00:00+00'::TIMESTAMPTZ;

SELECT
    job_title_short,
    job_location,
    job_posted_date AT TIME ZONE 'UTC+1' AT TIME ZONE 'GMT'
FROM job_postings_fact
WHERE job_location LIKE '%New York, NY%' 

SELECT
    '2026-01-01 00:00:00+00'::TIMESTAMPTZ;

SELECT
    EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC+1' AT TIME ZONE 'GMT') AS job_posted_hour,
    COUNT(job_id)
FROM job_postings_fact
WHERE job_location LIKE '%New York, NY%' 
GROUP BY EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC+1' AT TIME ZONE 'GMT')
ORDER BY job_posted_hour;

