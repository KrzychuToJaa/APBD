-- Grupa IAS_MK_pn_14:15_03
-- Członkowie: Krzysztof Kata 254776, Patryk Nagórka 254825, Jakub Żmijowski 254919

-- MS SQL Server

-- Przygotowanie stanu do wykonania poleceń nr 8
USE master; 

CREATE LOGIN new_login
WITH PASSWORD = 'new_password' MUST_CHANGE, DEFAULT_DATABASE = HR, CHECK_POLICY = ON, CHECK_EXPIRATION = ON;
GO

SELECT SERVERPROPERTY('IsIntegratedSecurityOnly') AS czy_tylko_windows;

USE HR;
CREATE USER new_user FOR LOGIN new_login;

GRANT INSERT, DELETE ON jobs TO new_user WITH GRANT OPTION;

-- INSERT musi być wykonany na użytkowniku new_login, polecenie powinno zakończyć się sukcesem
USE HR;
INSERT INTO dbo.jobs (job_id, job_title)
VALUES ('TEST', 'Stanowisko testowe');


USE master;

CREATE LOGIN new_login2
WITH PASSWORD = 'new_password2', DEFAULT_DATABASE = HR;
GO

USE HR;

CREATE USER new_user2 FOR LOGIN new_login2;

ALTER ROLE db_datareader ADD MEMBER new_user2;

-- Uprawnienia nadawane przez new_login
USE HR;
GRANT INSERT, DELETE ON jobs TO new_user2;




-- Właściwe zadanie 8.1 i 8.2
-- 8.1. Pozbaw użytkownika new_user uprawnień do usuwania stanowisk.
-- 8.2. Jako new_user2 spróbuj usunąć dodane wcześniej stanowisko.
USE HR;
REVOKE DELETE ON jobs FROM new_user CASCADE;


-- Polecenie na new_user2
DELETE FROM dbo.jobs
WHERE job_id = 'TEST';

-- Komunikat błędu:The DELETE permission was denied on the object 'jobs', database 'hr', schema 'dbo'.



-- Postgres

-- Przygotowanie stanu do wykonania poleceń nr 8
CREATE ROLE new_group NOLOGIN;
CREATE ROLE new_user2 LOGIN;
GRANT new_group TO new_user2;
ALTER ROLE new_user2 WITH PASSWORD 'new_password2';

SET ROLE new_user2;
RESET ROLE; --(żeby moc nadać uprawnienia)

-- Właściwe zadanie 8.1, 8.2 i 8.3
-- 8.1. Jako new_user2 spróbuj wyświetlić wszystkie kraje.
-- 8.2. Nadaj grupie użytkowników new_group uprawnienia do wyświetlania krajów.
-- 8.3. Jako new_user2 wyświetl wszystkie kraje.

SELECT * FROM countries;
-- Komunikat błędu: permission denied for table countries 

GRANT SELECT ON TABLE countries TO new_group;

SELECT * FROM countries;