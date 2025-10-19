SELECT 
    company_id,
    job_no_degree_mention
FROM 
    job_postings_fact
WHERE
    job_no_degree_mention = TRUE;

-- Création d'un CTE pour calculer le nombre total de jobs par company_id
-- et tri par ordre décroissant de nombre de jobs
WITH total_jobs AS (
    SELECT 
        company_id,
        COUNT(job_id) AS total_jobs
    FROM 
        job_postings_fact
    GROUP BY 
        company_id
)

-- Jointure entre la table company_dim et le CTE total_jobs
-- pour afficher le nom de l'entreprise et le nombre total de jobs  
SELECT 
    cd.name,
    total_jobs
FROM 
    company_dim AS cd
LEFT JOIN total_jobs USING(company_id)
ORDER BY total_jobs DESC;


-- Exercice
-- création d'un CTE pour calculer le nombre total de jobs par skill_id
-- et tri par ordre décroissant de nombre de jobs
WITH remote_job_skill_count AS (
    SELECT 
        skill_id,
        COUNT(job_id) AS job_count
    FROM 
        skills_job_dim
    INNER JOIN job_postings_fact AS jpf USING(job_id)
    WHERE
        jpf.job_work_from_home = TRUE
    GROUP BY 
        skill_id
    ORDER BY job_count DESC

)

-- Jointure entre la table skills_dim et le CTE skill_job_count
-- pour afficher le nom de chaque skill et le nombre total de jobs associés
SELECT
    skills,
    job_count
FROM
    remote_job_skill_count
INNER JOIN skills_dim AS sd USING(skill_id)
ORDER BY job_count DESC
LIMIT 5;



-- Exercice
-- Création d'un CTE pour catégoriser les entreprises en fonction du nombre total de jobs
WITH category_company AS (
    SELECT 
        company_id,
        COUNT(job_id) AS total_jobs,
        CASE 
            WHEN COUNT(job_id) <= 10 THEN '1-Low'
            WHEN COUNT(job_id) <= 50 THEN '2-Medium'
            ELSE '3-High'
        END AS job_quantity_level
    FROM 
        job_postings_fact
    GROUP BY 
        company_id
)

-- Jointure entre la table company_dim et le CTE category_company
-- pour afficher le nom de chaque entreprise, le nombre total de jobs et sa catégorie
SELECT 
    name AS company_name,
    total_jobs,
    job_quantity_level
FROM company_dim AS cd
INNER JOIN category_company USING(company_id)
