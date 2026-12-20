BEGIN;
UPDATE jobs SET min_salary = 5000 
WHERE job_title LIKE 'Programmer';
SELECT pg_sleep(15);
UPDATE employees SET salary = 5000 
WHERE employee_id = 103;
COMMIT;

