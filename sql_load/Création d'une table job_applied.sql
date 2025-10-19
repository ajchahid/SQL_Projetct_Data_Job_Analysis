-- Création d'une table job_applied
CREATE TABLE job_applied (
    job_id INT,
    application_date DATE,
    customer_resume BOOLEAN,
    resume_file_name VARCHAR(255),
    cover_letter_sent BOOLEAN,
    cover_letter_file_name VARCHAR(255),
    status VARCHAR(20)
);

-- controle de la table job_applied
SELECT * FROM job_applied;


-- Insertion de données dans la table job_applied
INSERT INTO job_applied (job_id, application_date, customer_resume, resume_file_name, cover_letter_sent, cover_letter_file_name, status)
VALUES (1, '2024-02-01', TRUE, 'resume.pdf', TRUE, 'cover_letter_01.pdf', 'Submitted'),
(2, '2024-02-02', FALSE, NULL, FALSE, NULL, 'Rejected'),
(3, '2024-02-03', TRUE, 'resume_03.pdf', TRUE, 'cover_letter_03.pdf', 'Submitted'),
(4, '2024-02-04', FALSE, NULL, FALSE, NULL, 'Rejected'),
(5, '2024-02-05', TRUE, 'resume_05.pdf', TRUE, 'cover_letter_05.pdf', 'Submitted');

-- Ajout d'une colonne contact à la table job_applied
ALTER TABLE job_applied
ADD contact VARCHAR(50);

-- Mise à jour des valeurs de la colonne contact dans la table job_applied
UPDATE job_applied
SET contact = 'John Doe'
WHERE job_id = 1;

UPDATE job_applied
SET contact = 'Jane Smith'
WHERE job_id = 2;

UPDATE job_applied
SET contact = 'Bob Johnson'
WHERE job_id = 3;

UPDATE job_applied
SET contact = 'Alice Brown'
WHERE job_id = 4;

UPDATE job_applied
SET contact = 'Charlie Wilson'
WHERE job_id = 5;

-- Renommage de la colonne contact en customer_name dans la table job_applied
ALTER TABLE job_applied
RENAME contact to customer_name;

-- Modification du type de données de la colonne customer_name en VARCHAR(100)
ALTER TABLE job_applied
ALTER COLUMN customer_name VARCHAR(100);

-- Suppression de la colonne customer_name de la table job_applied
ALTER TABLE job_applied
DROP COLUMN customer_name;

-- Suppression de la table job_applied - attention c'est irréversible
DROP TABLE job_applied;



