# /*

# SQL CHALLENGE: DATA ENGINEER JOB POSTING ANALYSIS

Goal:
Analyze Data Engineer job postings from 2024 to determine
WHEN jobs are posted and WHAT salary category they fall into.

TABLE:
job_postings_fact

FINAL RESULT SHOULD CONTAIN:
- month
- posting_hour
- salary_category
- job_count

## REQUIREMENTS

1. FILTER THE DATA

   * Only include jobs where job_title_short = 'Data Engineer'
   * Only include jobs posted during 2024

2. STANDARDIZE SALARY
   Determine the yearly salary for each job:

   * If salary_year_avg exists, use it

   * Otherwise, if salary_hour_avg exists, convert it to
     yearly salary using:

     salary_hour_avg * 2000

   * If neither salary exists, treat the salary as missing

3. CREATE SALARY CATEGORIES

   Missing salary -> 'Missing'
   Less than 75,000 -> 'Low'
   75,000 to less than 150,000 -> 'Medium'
   150,000 or higher -> 'High'

4. HANDLE TIMEZONES

   Assume job_posted_date is stored in UTC.

   Convert the timestamp to:

   ```
    America/New_York
   ```

   Then extract the hour from the converted timestamp.

5. HANDLE THE DATE

   Use DATE_TRUNC to group job postings by month.

6. AGGREGATE

   Count the number of jobs for each combination of:

   ```
    month
    posting_hour
    salary_category
   ```

7. ORDER THE RESULTS

   Choose an ordering that makes the results easy to analyze.

---

## CONCEPTS TO PRACTICE

CASE
WHEN / THEN / ELSE / END
DATE_TRUNC
EXTRACT
AT TIME ZONE
GROUP BY
COUNT
WHERE
ORDER BY
CTEs

---

## RULES

Allowed:

* Concepts/functions already learned
* Personal notes
* Previous course examples for reference

Not allowed:

* Looking up a completed solution
* Asking AI for the solution
* Copying someone else's query
* Using advanced SQL concepts not yet learned

Before writing SQL:

1. Write the solution logic in plain English.
2. Break the problem into smaller transformations.
3. Then write the query.

If an error occurs:

* Spend at least 5 minutes debugging it yourself.
* Identify whether it is a syntax problem or a logic problem.
* Document useful mistakes and lessons learned.

---

## TIME LIMIT

Maximum: 60 minutes

10 min -> Plan the logic
35 min -> Build the query
15 min -> Debug

Stop after 60 minutes, even if unfinished.

The goal is NOT simply to produce a working query.

The goal is to practice breaking down a real data problem,
choosing the right SQL transformations, and explaining why
each transformation is necessary.

============================================================
*/

SELECT 
   EXTRACT(HOUR FROM job_posted_date AT TIME ZONE 'UTC+1' AT TIME ZONE 'America/New York') AS hour,
   DATE_TRUNC('month', job_posted_date) AS trunc_month,
CASE
   WHEN salary_year_avg IS NULL THEN 'Missing'
   WHEN salary_year_avg < 75,000 THEN 'Low'
   WHEN salary_year_avg < 150,000 THEN 'Medium'
   WHEN salary_year_avg >= 150,000 THEN 'High'
END AS salary_categorization,
COUNT(*) AS job_id AS job_count
WHERE job_title_short = 'Data Engineer' AND job_posted_date = 2024


