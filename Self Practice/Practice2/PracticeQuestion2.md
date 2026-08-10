Awesome. This is your first **real assessment**.

From this point on, I'm your senior data engineer—not your instructor.

I won't guide you unless you explicitly ask for a hint.

---

# 🧪 SQL Business Translation Exam #1

## Scenario

You're working for a recruiting company.

The Sales Director asks:

> "We're looking for companies that are actively investing in Data Analyst hiring.
>
> I don't want companies that posted just one or two jobs.
>
> I also don't want companies that advertise lots of jobs but don't specify the skills they're looking for.
>
> I need a report that highlights companies with meaningful hiring activity and clear technical expectations."

---

## Required Output

Return:

* company_name
* total_data_analyst_jobs
* average_salary
* total_distinct_skills

---

## Business Rules

Only include companies that:

* posted at least **3** Data Analyst jobs
* have an average salary greater than the overall average salary of Data Analyst jobs
* requested at least **8 distinct skills** across those jobs

Sort by:

1. total_data_analyst_jobs DESC
2. average_salary DESC

---

# 📋 Your Task

Do **not** write SQL yet.

Submit only your planning.

Use exactly this structure.

---

## Part A — Business Translation

1. What decision is the business trying to make?

2. Rewrite the business request in your own words.

---

## Part B — Business Questions

Break the request into the business questions you need to answer.

(Usually 2–4 questions.)

---

## Part C — Metrics

List every metric you need.

Do **not** mention SQL functions.

Write them in business language.

---

## Part D — Business Rules

List every rule that determines whether a company qualifies.

---

## Part E — Grain

Answer:

> What does one row in the final output represent?

---

## Part F — Intermediate Datasets

For each dataset answer:

* One row represents...
* Purpose...
* Columns...

---

## Part G — Benchmark

Answer:

* Is there a benchmark?
* Is it one value or many values?
* Why?

---

## Part H — SQL Strategy

Only now answer:

* Will you use CTEs?
* Why?
* Roughly how many do you expect?

**Do not write any SQL.**

---

# ⏱️ Time Limit

45 minutes.

---

# 🚫 Exam Rules

* No SQL.
* No asking about syntax.
* No thinking about `GROUP BY` first.
* Think like an engineer designing a report.

---

# 📝 How I'll Grade It

I'll score you out of **100** across:

* Business translation
* Business decomposition
* Metrics
* Business rules
* Dataset design
* Grain
* Benchmark reasoning
* SQL strategy

If you score **85+**, you've shown me that you're no longer just writing SQL—you've started thinking like someone who designs data transformations before implementing them.

Take your time. I won't interrupt your reasoning unless you ask for a hint.

