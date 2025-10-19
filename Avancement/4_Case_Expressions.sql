-- Création d'une table avec le type de location de chaque job
-- Local : job_location contient 'France'
-- Remote : job_location est 'Anywhere'
-- Onsite: sinon
WITH jobs_with_location_type AS ( -- CTE (Common Table Expression) > en francais: expression de table commune
    SELECT
        job_id,
        job_title,
        -- Utilisation de CASE pour créer la colonne location_type
        CASE 
            WHEN job_location LIKE '%France%' THEN 'Local'  
            WHEN job_location = 'Anywhere' THEN 'Remote'
            ELSE 'Onsite'
        END AS location_type
    FROM job_postings_fact
) -- Fin du CTE

-- Utilisation de la table pour afficher les jobs en local ou en remote
-- filtre sur les jobs en local ou en remote
SELECT
    location_type,
    COUNT(job_id) AS job_count
    
FROM jobs_with_location_type AS jwlt
-- Utilisation de USING pour joindre la table avec job_postings_fact
-- USING fonctionne comme une clé primaire et une clé étrangère en même temps
-- Entre la table jobs_with_location_type et job_postings_fact sur la colonne job_id
INNER JOIN job_postings_fact USING(job_id) 
-- WHERE location_type != 'out of France'
WHERE job_title_short = 'Data Analyst'
GROUP BY location_type
ORDER BY job_count DESC;



-- Utilisation et intégration de CASE dans une requête
-- Simplication du code en utilisant CASE directement dans la requête
SELECT
    CASE 
        WHEN job_location LIKE '%France%' THEN 'Local'  
        WHEN job_location = 'Anywhere' THEN 'Remote'
        ELSE 'Onsite'
    END AS location_type,
    COUNT(job_id) AS Nb_jobs
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY location_type
ORDER BY Nb_jobs;



