CREATE TABLE IF NOT EXISTS janurary2_job AS
    SELECT * 
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 1
    Limit 10    
