-- conversion texte en date
SELECT '01/02/2025'::DATE;

-- conversion texte en booléen
SELECT 'TRUE'::BOOLEAN;

-- conversion texte en entier   
SELECT '112'::INTEGER;

-- conversion texte en flottant
SELECT '112.5'::FLOAT;

-- ::DATE correspond à "en date" les :: correspond à "en"
SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date::DATE AS date
FROM 
    job_postings_fact
LIMIT 100;

-- changement de timezone de la date de UTC à Europe/Paris
SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'Europe/Paris' AS date_time,
    EXTRACT(MONTH FROM job_posted_date) AS month, -- extraire le mois de la date
    EXTRACT(YEAR FROM job_posted_date) AS year, -- extraire l'année de la date
    EXTRACT(DAY FROM job_posted_date) AS day -- extraire le jour de la date
FROM 
    job_postings_fact
LIMIT 100;

-- nombre de job postés par mois pour le job "Data Analyst"
SELECT
    EXTRACT(MONTH FROM job_posted_date) AS month, -- extraire le mois de la date
    count(job_id) AS count_jobs
FROM 
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
GROUP BY
    month
ORDER BY
    count_jobs DESC;


-- COALESCE permet de remplacer par une valeur par défaut si la valeur est NULL
-- dans AVG cela n'impact pas le résultat final car les NULL sont ignorés
-- requete permettant d'afficher les salaires moyens par type de schedule 
-- pour les jobs postés à partir de juin 2023
SELECT
    job_schedule_type,
    AVG(salary_hour_avg) AS avg_hourly_salary,
    AVG(salary_year_avg) AS avg_yearly_salary
FROM 
    job_postings_fact
WHERE
    job_posted_date::DATE >= '2023-06-01' AND
    (salary_hour_avg IS NOT NULL OR
    salary_year_avg  IS NOT NULL)
GROUP BY
    job_schedule_type
ORDER BY
    job_schedule_type;


-- Exercice : Nombre de job postés par mois, sur la time zone de New York
SELECT
    EXTRACT(MONTH FROM job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York') AS month, -- extraire le mois de la date
    COUNT(job_id) AS count_jobs
FROM 
    job_postings_fact
GROUP BY
    month
ORDER BY
    month;

-- Exercice
-- Rechercher les entreprises qui offrent un plan de santé pour leurs employés
-- Période est le 2e quadrimestre de 2023
-- imposer d'utiliser "Extract" pour faire le filtre
SELECT 
    corp.name AS company_name,
    COUNT(job.job_id) AS job_count
FROM 
    company_dim as corp
JOIN 
    job_postings_fact AS job 
    ON corp.company_id = job.company_id
WHERE
    job_health_insurance = TRUE
    AND EXTRACT(MONTH FROM job.job_posted_date) between 5 and 8
GROUP BY
    company_name
ORDER BY
    job_count DESC;
