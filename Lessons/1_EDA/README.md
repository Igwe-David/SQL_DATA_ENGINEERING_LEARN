# Exploratory Data Analysis w/ SQL: Job Market Analytics

![EDA Project Overview](../images/1_1_Project1_EDA.png)

A SQL project analyzing the data engineer job market using real-world job posting data. It demonstrates my ability to write production-quality analytical SQL, design efficient queries, and translate business questions into data-driven insights.

---

## Executive Summary

This project is built around three analytical queries that answer key questions about the remote data engineering job market:

1. [`01_top_demanded_skills.sql`](./01_top_demanded_skills.sql) — which skills appear most in job postings
2. [`02_top_paying_skills.sql`](./02_top_paying_skills.sql) — which skills command the highest median salaries
3. [`03_optimal_skills.sql`](./03_optimal_skills.sql) — a custom scoring algorithm that balances both dimensions

Rather than stopping at simple frequency counts, the project builds progressively — each query addressing a limitation of the one before it.

---

## Problem & Context

Job market analysis for data engineers comes down to three questions:

- Which skills are most in-demand?
- Which skills command the highest salaries?
- What's the optimal skill set when you weigh both demand and compensation together?

The dataset is a data warehouse built on a star schema:

![Data Warehouse Schema](../images/1_2_Data_Warehouse.png)

- **Fact table:** `job_postings_fact` — job titles, locations, salaries, dates
- **Dimension tables:** `company_dim` (company info), `skills_dim` (skills catalog)
- **Bridge table:** `skills_job_dim` — resolves the many-to-many relationship between postings and skills

---

## Tech Stack

| Tool | Role |
|------|------|
| DuckDB | Query engine for fast OLAP-style analytics |
| SQL | ANSI-style with analytical functions |
| Star schema | Fact + dimension + bridge table data model |
| VS Code + DuckDB CLI | Development environment |
| Git / GitHub | Version control |

---

## The Three Queries

### Query 1: Top Skills by Demand

Finds the 10 most frequently requested skills in remote Data Engineer postings — useful for understanding what recruiters actually screen for.

```sql
SELECT 
    s.skills,
    COUNT(*) AS occurrence_count
FROM job_postings_fact AS j
JOIN skills_job_dim AS sj ON j.job_id = sj.job_id
JOIN skills_dim AS s ON sj.skill_id = s.skill_id
WHERE 
    j.job_title_short = 'Data Engineer'
    AND j.job_work_from_home = True
GROUP BY 
    s.skills
ORDER BY
    occurrence_count DESC
LIMIT 10;
```

---

### Query 2: Top Skills by Median Salary

Ranks skills by median salary to surface high-value expertise that demand-only analysis misses. High volume doesn't always equal high pay.

The `HAVING COUNT(*) > 100` filter removes ultra-rare skills where a single outlier posting would otherwise distort the median.

```sql
SELECT 
    s.skills,
    ROUND(MEDIAN(j.salary_year_avg), 0) AS median_salary,
    COUNT(*) AS occurrence_count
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
    COUNT(*) > 100
ORDER BY
    median_salary DESC,
    occurrence_count DESC
LIMIT 10;
```

---

### Query 3: Optimal Skill Score

The core of the project. A high-demand skill can be low-paying; a high-paying skill can have barely any job volume. This query normalizes both into a single `optimal_score` so neither dimension drowns out the other.

**Formula:**

```
optimal_score = (LN(occurrence_count) × median_salary) / 1,000,000
```

`LN()` compresses raw job counts so a skill with 10,000 postings doesn't overpower one with 500. Dividing by 1,000,000 scales the output into a readable range (e.g., `1,350,000 → 1.35`).

```sql
SELECT 
    s.skills,
    ROUND(MEDIAN(j.salary_year_avg), 0)                              AS median_salary,
    COUNT(*)                                                          AS occurrence_count,
    ROUND((LN(COUNT(*)) * MEDIAN(j.salary_year_avg)) / 1000000, 2)  AS optimal_score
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
```

---

## Key Insights

- **SQL and Python dominate demand** — each appears in roughly 29,000 job postings, making them the clear baseline requirements
- **Cloud platforms are non-negotiable** — AWS and Azure rank consistently across both demand and salary
- **Infrastructure skills pay a premium** — Kubernetes, Docker, and Terraform are associated with above-average compensation
- **Apache Spark holds strong** — high demand with competitive salaries makes it one of the more reliable upskilling investments

---

## SQL Skills Demonstrated

**Query design:** multi-table `INNER JOIN`, `GROUP BY`, `ORDER BY DESC`, `LIMIT` for top-N analysis, `HAVING` for post-aggregation filtering, `NULL` handling via `IS NOT NULL`

**Analytics techniques:** `COUNT()`, `MEDIAN()`, `ROUND()` for statistical summaries; `LN()` for logarithmic normalization; custom derived metrics combining multiple aggregates

---

## Learning & Struggle Log

### 1. SQL Execution Order: Why Aliases Break Inside SELECT

In early versions of Query 3, I tried referencing column aliases (`occurrence_count`, `median_salary`) inside the same `SELECT` block to build the `optimal_score` formula. SQL threw a syntax error every time.

The root cause is that SQL evaluates all `SELECT` expressions simultaneously — an alias doesn't exist yet when the rest of the clause is being parsed. You can't reference something that hasn't been created.

The fix was straightforward once I understood what was happening: pass the raw aggregate functions directly into the formula.

```sql
-- Broken — aliases don't exist at this stage
ROUND((LN(occurrence_count) * median_salary) / 1000000, 2) AS optimal_score

-- Works — raw aggregates used directly
ROUND((LN(COUNT(*)) * MEDIAN(j.salary_year_avg)) / 1000000, 2) AS optimal_score
```

---

### 2. WHERE vs. HAVING: The Post-Aggregation Filter

I initially placed the count threshold inside `WHERE`, which failed because `WHERE` runs before grouping — it has no visibility into aggregate values like `COUNT(*)`.

`HAVING` is what runs after `GROUP BY`, making it the correct clause for filtering on aggregated results. Once that clicked, the logic became much cleaner.

```sql
-- Wrong — WHERE can't see COUNT(*)
WHERE COUNT(*) >= 100

-- Correct — HAVING filters after aggregation
HAVING COUNT(*) >= 100
```

---

### 3. Finding the Right Logarithmic Base

The first combined score attempt was raw multiplication: job count × median salary. The problem was immediately visible — demand numbers in the thousands dwarfed salary values and made the salary dimension nearly irrelevant.

I tested two log transforms before landing on the right one:

| Transform | Example | Result |
|-----------|---------|--------|
| None | 10,000 × $150K | Demand overwhelms salary entirely |
| `LOG()` base 10 | 100 → 2, 10,000 → 4 | Too compressed — demand loses all meaning |
| `LN()` base *e* | 100 → 4.6, 10,000 → 9.2 | Balanced — compresses without flattening |

`LN()` preserved meaningful differences between skill volumes while bringing the numbers down to a scale comparable with salary. The `/1000000` at the end was just a cleanup step to make the output presentable.

---

## Key Takeaways

- Demand and salary measure different things — neither alone gives the full picture
- Median is more reliable than mean for salary data; it's less sensitive to outlier postings
- Logarithmic scaling is useful whenever two variables operate at vastly different magnitudes
- `HAVING` filters after aggregation; `WHERE` filters before — confusing the two breaks aggregate queries
- SQL's execution order isn't obvious until you hit it in practice; aliases created in `SELECT` aren't available within the same `SELECT` clause