-- Grupa IAS_MK_pn_14:15_03
-- Członkowie: Krzysztof Kata 254776, Patryk Nagórka 254825, Jakub Żmijowski 254919

-- MS SQL Server
--1.1. Wyświetl wszystkie otwarte w ramach sesji transakcje.
--1.2. Wyświetl pensję pracownika o identyfikatorze równym 100.
--1.3. Rozpocznij transakcję.
--1.4. Wyświetl wszystkie otwarte w ramach sesji transakcje.
--1.5. Podwyższ o 1000 zł pensję pracownika o identyfikatorze równym 100.
--1.6. Wyświetl pensję pracownika o identyfikatorze równym 100.
--1.7. Zatwierdź transakcję.
--1.8. Wyświetl wszystkie otwarte w ramach sesji transakcje.
--1.9. Wyświetl pensję pracownika o identyfikatorze równym 100.

--1.1
SELECT @@TRANCOUNT as otwarte_sesje;
--1.2
SELECT salary FROM employees WHERE employee_id = 100;
--1.3
BEGIN TRAN;
--1.4
SELECT @@TRANCOUNT as otwarte_sesje;
--1.5
UPDATE employees
SET salary = salary + 1000
WHERE employee_id = 100;
--1.6
SELECT salary FROM employees WHERE employee_id = 100;
--1.7.
COMMIT;
--1.8
SELECT @@TRANCOUNT as otwarte_sesje;
--1.9
SELECT salary FROM employees WHERE employee_id = 100;


--PostreSQL
-- 1.1. Wyświetl maksymalną pensję na stanowisku Programmer.
-- 1.2. Rozpocznij transakcję.
-- 1.3. Podwyższ o 1000 zł maksymalną pensję na stanowisku Programmer.
-- 1.4. Wyświetl maksymalną pensję na stanowisku Programmer.
-- 1.5. Zatwierdź transakcję.
-- 1.6. Wyświetl maksymalną pensję na stanowisku Programmer.

--1.1
SELECT max_salary FROM jobs WHERE job_title LIKE 'Programmer';
-- 1.2
BEGIN TRANSACTION;
-- 1.3
UPDATE jobs
SET max_salary = max_salary + 1000
WHERE job_title LIKE 'Programmer';
--1.4
SELECT max_salary FROM jobs WHERE job_title LIKE 'Programmer';
-- 1.5
COMMIT;
-- 1.6
SELECT max_salary FROM jobs WHERE job_title LIKE 'Programmer';
