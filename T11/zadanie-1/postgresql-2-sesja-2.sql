BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;

DO $$
DECLARE salary jobs.max_salary%TYPE;
BEGIN
    SELECT max_salary INTO salary FROM jobs WHERE job_title = 'Programmer';
    salary = salary - 2000;
    UPDATE jobs SET max_salary = salary WHERE job_title = 'Programmer';
    RAISE NOTICE 'salary: %', salary;
END;
$$;

COMMIT;
