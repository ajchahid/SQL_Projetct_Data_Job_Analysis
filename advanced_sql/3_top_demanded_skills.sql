with top_demanded_skills AS (
    SELECT 
        skills,
        COUNT(job_id) AS demand_count
    FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sjd USING(job_id)
    INNER JOIN skills_dim USING(skill_id)
    WHERE
        job_title_short = 'Data Analyst' 
    GROUP BY
        skills
    ORDER BY
        demand_count DESC
    LIMIT 5
    )
-- une fois les jointures faite on peut compter le nombre d'emplois par compétence
-- faire appel au différente colonne des différente table pour avoir les détails des compétences

SELECT 
    *
FROM
    top_demanded_skills


