## SQL Practice Exercise — Job Postings Database

A scenario-based exercise using everything you've covered today: schemas, INSERT/UPDATE/MERGE, keys, ALTER TABLE, and data type conversions.

---

### Setup

```sql
ATTACH 'jobs_practice.duckdb' AS jobs_practice;
CREATE SCHEMA IF NOT EXISTS jobs_practice.staging;
```

---

### Part 1 — Keys & Table Design
Create a table `staging.companies` with:
- `company_id` as a column that **cannot have duplicates**
- `company_name` that also cannot repeat
- `industry` as plain text
- `is_hiring` as true/false

**Goal:** pick the right key for each requirement (PRIMARY KEY vs UNIQUE).

---

### Part 2 — INSERT (and break it on purpose)
Insert 3 companies. Then deliberately run the same INSERT again.

**Goal:** watch it fail. Write one sentence explaining *why* it failed, in your own words.

---

### Part 3 — Build a Second Table with a Foreign Key
Create `staging.job_postings` with:
- `posting_id` as the unique identifier
- `company_id` that must reference an existing company
- `role_name`
- `posted_date`

Try inserting a job posting with a `company_id` that doesn't exist in `companies`.

**Goal:** confirm the FOREIGN KEY blocks it. Write down the error message you get.

---

### Part 4 — UPDATE vs MERGE
1. Use `UPDATE` to mark one company as no longer hiring (`is_hiring = FALSE`).
2. Now imagine you get a daily feed of 3 companies — some already exist, some are new. Write a `MERGE` statement that updates existing companies and inserts new ones in one go.

**Goal:** notice how MERGE removes the need to check "does this exist?" manually.

---

### Part 5 — ALTER TABLE
Requirements just changed. Modify `staging.job_postings`:
1. Add a `salary_range` column (VARCHAR)
2. Add a `remote_allowed` column (BOOLEAN, default `FALSE`)
3. Rename `posted_date` to `date_posted`
4. Drop a column you added by mistake (add one first just to drop it)

---

### Part 6 — Data Type Conversion Challenge
1. Convert `remote_allowed` (BOOLEAN) to INTEGER. Confirm TRUE/FALSE become 1/0.
2. Try converting `company_name` (VARCHAR) to INTEGER. **Predict** if it will fail before running it — then run it and check if you were right.
3. Use `CAST` (not ALTER) to temporarily show `posting_id` as text in a `SELECT` query, without changing the actual table.

---

### Part 7 — Idempotency Test
Write a query that you can run **5 times in a row** without creating duplicates or errors — using what you now know about MERGE and keys.

**Goal:** prove to yourself you understand idempotency, not just define it.

---

### Self-Check Questions (answer in your own words, no AI)

1. Why did Part 2 fail but Part 4's MERGE wouldn't?
2. What's the actual difference between PRIMARY KEY and UNIQUE in your own words?
3. Why is converting TO VARCHAR always safe, but converting FROM VARCHAR risky?
4. If you dropped the `remote_allowed` column right now, could you get the data back? What does that tell you about how you should treat DROP COLUMN in real pipelines?

---

This forces you to apply every concept from today in a connected scenario rather than isolated snippets — which is closer to how you'd actually use SQL in a real pipeline. Want me to also build a slightly harder version involving JOINs once you're done with this one?