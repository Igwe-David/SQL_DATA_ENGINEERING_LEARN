ATTACH 'jobs_practice.duckdb' AS jobs_practice;
CREATE SCHEMA IF NOT EXISTS jobs_practice.staging;
CREATE TABLE IF NOT EXISTS staging.companies(
  	company_id INTEGER PRIMARY KEY,
  	company_name VARCHAR UNIQUE,
  	industry VARCHAR,
  	is_hiring BOOLEAN);
    
INSERT INTO staging.companies( company_id,company_name,industry,is_hiring)
VALUES (1, MTN, Telecom, FALSE),
       (2, BUAFOODS, Agric, TRUE),
       (3, ARADEL, ENERGY & POWER, TRUE);
    
CREATE TABLE IF NOT EXISTS staging.job_postings(
  	posting_id INTEGER PRIMARY KEY,
  	company_id INTEGER REFERENCES staging.companies(company_id),
  	role_name VARCHAR,
  	posted_date DATE);
    
UPDATE staging.companies
SET is_hiring = TRUE
WHERE company_id = 1;
MERGE INTO staging.companies AS existing
USING (SELECT 4 AS company_id, 'DANGOTE' AS company_name, 'Manufacturing' AS industry, TRUE AS is_hiring) AS source
ON (existing.id = source.id)
WHEN MATCHED THEN 
UPDATE SET 
   company_name = source.company_name
   industry = source.industry
   is_hiring = source.is_hiring
WHEN NOT MATCHED THEN
INSERT (company_id, company_name, industry, is_hiring)
VALUES (source.company_id, source.company_name, source.industry, source.is_hiring);
  
ALTER TABLE staging.job_postings ADD COLUMN salary_range VARCHAR;
ALTER TABLE staging.job_postings RENAME COLUMN posted_date TO date_posted;
ALTER TABLE staging.job_postings ADD COLUMN dummy_column VARCHAR;
ALTER TABLE staging.job_postings DROP COLUMN dummy_column;
 
 -- 1)TRUE 2)It would fail 3)Dont understand the question
 
 -- PART 7) i dont understand is it a new table creation query with keys
 
 -- self check: part 2 failed due to the unique identifiers part 4 didnt due to conditionals , primary is for numbers unique is for ltters, i dont know maybe because its easier to interpret varchar than other data types, no the data cant be gotten back this tells me that i should avoid using the drop column unless necessary