WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        salary_year_avg,
        cd.name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim As cd USING(company_id)
    WHERE
        job_title_short = 'Data Analyst' AND
        job_location = 'Anywhere' AND
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)


-- Jointure avec skills_job_dim pour obtenir les compétences associées aux emplois
-- Jointure avec skills_dim pour obtenir les détails des compétences
-- Sélection de toutes les colonnes des tables jointes
-- La jointure des tables est cumulée, donc chaque compétence est associée à chaque emploi
SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim AS sjd USING(job_id)
INNER JOIN skills_dim USING(skill_id)


 