BEGIN TRANSACTION;
SELECT e.employee_id, e.first_name, e.last_name 
FROM employees e
WHERE MONTH(e.hire_date) = 12;
WAITFOR DELAY '00:00:15';
SELECT e.employee_id, e.first_name, e.last_name 
FROM employees e
WHERE MONTH(e.hire_date) = 12;
COMMIT TRANSACTION;