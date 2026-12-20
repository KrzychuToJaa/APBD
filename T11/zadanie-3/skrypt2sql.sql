BEGIN TRANSACTION;
INSERT INTO employees (employee_id, first_name, last_name, email, phone_number, hire_date, job_id, salary, commission_pct, manager_id, department_id)
VALUES (242, 'Błażej', 'Skrzypas', 'skrzypas@chlop.pl', '600200100', CONVERT(DATE, '01-12-2026', 105), 'PU_MAN', 16000, NULL, 100, 30);
COMMIT TRANSACTION;

