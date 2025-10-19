-- Créer une table pour les offres d'emploi postées en janvier
CREATE TABLE IF NOT EXISTS janurary_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 1;

-- Créer une table pour les offres d'emploi postées en février
CREATE TABLE IF NOT EXISTS february_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 2;

-- Créer une table pour les offres d'emploi postées en mars
CREATE TABLE IF NOT EXISTS march_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 3;

-- Créer une table pour les offres d'emploi postées en avril
CREATE TABLE IF NOT EXISTS april_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 4;  

-- Créer une table pour les offres d'emploi postées en mai
CREATE TABLE IF NOT EXISTS may_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 5;

-- Créer une table pour les offres d'emploi postées en juin
CREATE TABLE IF NOT EXISTS june_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 6;

-- Créer une table pour les offres d'emploi postées en juillet
CREATE TABLE IF NOT EXISTS july_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 7;

-- Créer une table pour les offres d'emploi postées en août
CREATE TABLE IF NOT EXISTS august_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 8;

-- Créer une table pour les offres d'emploi postées en septembre
CREATE TABLE IF NOT EXISTS september_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 9;

-- Créer une table pour les offres d'emploi postées en octobre
CREATE TABLE IF NOT EXISTS october_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 10;

-- Créer une table pour les offres d'emploi postées en novembre
CREATE TABLE IF NOT EXISTS november_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 11;

-- Créer une table pour les offres d'emploi postées en décembre
CREATE TABLE IF NOT EXISTS december_job AS
SELECT * FROM job_postings_fact
WHERE EXTRACT(MONTH FROM job_posted_date) = 12;