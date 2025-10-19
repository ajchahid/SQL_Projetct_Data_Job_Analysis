with top_demanded_skills AS (
    SELECT 
        skill_id,
        skills,
        COUNT(job_id) AS demand_count
    FROM job_postings_fact AS jpf
    INNER JOIN skills_job_dim AS sjd USING(job_id)
    INNER JOIN skills_dim AS sd USING(skill_id)
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL
    GROUP BY
        skill_id,
        skills
    ), top_paying_skills AS (
    SELECT
        skill_id,
        skills,
        ROUND(AVG(salary_year_avg), 0) AS avg_salary
    FROM
        job_postings_fact
    INNER JOIN skills_job_dim AS sjd USING(job_id)
    INNER JOIN  skills_dim AS sd USING(skill_id) 
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg IS NOT NULL
    GROUP BY
        skill_id,
        skills
)

SELECT 
    *
FROM
    top_demanded_skills
INNER JOIN top_paying_skills USING(skill_id)
order by
    demand_count DESC,
    avg_salary DESC
LIMIT 25

