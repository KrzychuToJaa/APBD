SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRANSACTION;

DECLARE @salary NUMERIC(8, 2);
SELECT @salary = salary FROM employees WHERE employee_id = 100;
SET @salary = @salary - 2000;
UPDATE employees SET salary = @salary WHERE employee_id = 100;
SELECT @salary AS salary;

COMMIT;
