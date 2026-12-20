BEGIN TRANSACTION;
SELECT e.employee_id, e.first_name, e.last_name, e.hire_date
FROM employees e
WHERE MONTH(e.hire_date) = 12;
WAITFOR DELAY '00:00:15';
SELECT e.employee_id, e.first_name, e.last_name, e.hire_date
FROM employees e
WHERE MONTH(e.hire_date) = 12;
COMMIT TRANSACTION;