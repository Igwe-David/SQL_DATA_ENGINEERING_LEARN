
# **SQL Assessment: Hiring Market Intelligence**

Practical assessment

SQL / DuckDB

Intermediate beginner


## **1. The business scenario**

You have just joined a company called **TalentScope Analytics** as a junior data engineer.

TalentScope collects job posting data from different companies and sells labour-market intelligence to:

- Recruitment agencies.
- Companies planning their hiring budgets.
- HR departments.
- Job seekers researching salary expectations.

The company has noticed a problem.

Its clients are asking questions such as:

1. Which job categories have the highest salaries?
2. Which companies are offering competitive salaries?
3. How is the job market changing over time?
4. Are companies increasing or decreasing their advertised salaries?
5. How reliable is the salary information in our dataset?

Your manager has asked you to prepare a SQL analysis that answers these questions.

**Your job isn't just to retrieve data. Your job is to produce trustworthy business information.**

## **2. Your available data**

Use your existing `data_jobs` database and the tables you've been working with.

Your main table is:

`job_postings_fact`

Relevant columns include:

| Column               | Meaning                          |
| -------------------- | -------------------------------- |
| `job_id`             | Unique job posting identifier    |
| `company_id`         | Company identifier               |
| `job_title`          | Full job title                   |
| `job_title_short`    | Standardized job category        |
| `job_posted_date`    | Date the job was posted          |
| `salary_year_avg`    | Advertised average yearly salary |
| `salary_hour_avg`    | Advertised average hourly salary |
| `job_work_from_home` | Whether the job is remote        |
| `job_country`        | Country of the job               |

You can also use your company and skills dimension tables where appropriate.

Do not invent columns. Inspect your actual schema before writing queries.

# **3. The assessment**

There are five business tasks. Complete them in order.

## **Task 1 — Establish data quality**

Foundation

Before TalentScope sells insights, it needs to understand the quality of its data.

Your manager wants to know:

**A.** How many total job postings exist?

**B.** How many postings have a missing annual salary?

**C.** How many postings have a missing hourly salary?

**D.** What percentage of all postings have an annual salary?

**E.** Are there duplicate `job_id` values?

**Business reason:** A company cannot make reliable salary decisions using incomplete or duplicated information without understanding its limitations.

**Skills tested:** `COUNT`, `CASE`, `IS NULL`, aggregations, subqueries or CTEs.

## **Task 2 — Build a salary benchmarking report**

Business analysis

TalentScope wants to help clients understand how salaries differ across job categories.

Produce a report showing:

| Required output | Description            |
| --------------- | ---------------------- |
| Job category    | Standardized job title |
| Total postings  | Number of job postings |
| Average salary  | Average annual salary  |
| Minimum salary  | Lowest annual salary   |
| Maximum salary  | Highest annual salary  |
| Median salary   | Middle annual salary   |

Requirements:

- Exclude postings with missing annual salaries from salary calculations.
- Group results by `job_title_short`.
- Sort by average salary, highest first.
- Only show categories with at least 10 postings with valid annual salaries.

**Business question:** Which job categories offer the highest annual salaries, and how much variation exists within each category?

**Skills tested:** `GROUP BY`, `HAVING`, `AVG`, `MIN`, `MAX`, `MEDIAN`, `ORDER BY`, `WHERE`.

## **Task 3 — Create a salary classification system**

Business logic

TalentScope wants to classify job postings into salary bands to make its reports easier for clients to understand.

Use these business rules:

| Salary             | Classification |
| ------------------ | -------------- |
| Missing salary     | Missing        |
| Below $75,000      | Low            |
| $75,000–$149,999   | Medium         |
| $150,000 and above | High           |

Your task:

1. Create a query that classifies every posting using `CASE`.
2. Count the number of postings in each salary category.
3. Calculate the percentage of total postings in each category.
4. Sort the categories meaningfully.

**Business question:** What proportion of advertised jobs fall into each salary band?

**Skills tested:** `CASE`, CTEs, aggregations, arithmetic, NULL handling.

## **Task 4 — Investigate company salary trends**

Window functions

This is where you apply what you've just learned.

TalentScope wants to investigate how advertised salaries change between successive job postings from the same company.

Your report should contain:

- `company_id`
- `job_title`
- `job_title_short`
- `job_posted_date`
- `salary_year_avg`
- Previous posting's annual salary.
- Difference between current and previous salary.

Requirements:

1. Only include postings with a valid annual salary.
2. Partition the data by company.
3. Order each company's postings chronologically.
4. Use `LAG()` to retrieve the previous salary.
5. Calculate the salary difference.
6. Sort the final results by company and posting date.

Then answer:

- Which postings have positive salary changes?
- Which have negative salary changes?
- Which have no salary change?
- Why does the first qualifying posting for a company have a NULL previous salary?

**Business question:** How are advertised salaries changing across successive postings by the same company?

**Skills tested:** `LAG`, `PARTITION BY`, window `ORDER BY`, arithmetic, filtering.

Important: This compares different postings, potentially for different job titles. Don't claim it measures salary increases for the same role.

## **Task 5 — Produce the management report**

Putting it together

Your manager doesn't want five disconnected queries. They want a concise report that helps them understand the market.

Use the results from your previous tasks to write a short management summary.

Answer these questions using your actual SQL results:

1. Which job category has the highest average annual salary?
2. Which category has the greatest difference between its minimum and maximum salaries?
3. What percentage of postings have missing annual salary information?
4. Which salary band contains the most postings?
5. What can TalentScope conclude about company salary trends?
6. What limitations should management understand before selling these insights?

You must support your conclusions with your query results. Don't invent findings.

# **4. Rules of engagement**

I want to assess your reasoning, not how well you can copy SQL syntax.

1. Use DuckDB.
2. You can consult your previous notes and course materials.
3. You can use AI to understand an error, but don't ask AI to write the assessment queries for you.
4. Don't look for solutions online.
5. Explain your reasoning before writing each query.
6. If a query produces unexpected results, investigate rather than immediately changing the code.

**I will not give you the solution before you attempt each task.**

When you submit a query, I'll review it like a senior data engineer reviewing a junior engineer's work.

I'll distinguish between:

- Syntax errors.
- Logical errors.
- Data-quality problems.
- Incorrect business assumptions.
- Inefficient or poorly structured SQL.
- Correct, production-minded reasoning.

# **5. How you'll be evaluated**

## **Assessment scorecard**

**Business understanding**

15 marks

**SQL correctness**

25 marks

**Data quality and NULL handling**

20 marks

**Query logic and reasoning**

20 marks

**Interpretation of results**

15 marks

**Query organisation**

5 marks

**Total**

# **100 marks**

The objective isn't to score 100 immediately. It's to discover where your SQL reasoning is strong and where it breaks down.

# **6. Start with Task 1**

Don't attempt all five tasks at once.

For your first submission, give me:

1. Your understanding of the business problem.
2. The SQL query you wrote for Task 1A.
3. The result you obtained.
4. Your explanation of why you wrote the query that way.

**One more thing:** Don't rush to Task 2. A good data engineer understands the data before analysing it.

I want you to develop the habit of thinking like someone responsible for the quality of a company's data, not someone simply trying to finish a SQL course.