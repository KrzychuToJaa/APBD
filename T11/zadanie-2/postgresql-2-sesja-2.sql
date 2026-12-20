BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
UPDATE jobs SET max_salary = max_salary + 1000 WHERE job_title = 'Programmer';
COMMIT;
