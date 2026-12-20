# Zadanie 4 
*** Polecenie dla SQL Server ***
1. W ramach sesji nr 1 rozpocznij transakcję.
2. W ramach sesji nr 1 wyświetl listę blokad, za które odpowiedzialna jest ta sesja.
3. W ramach sesji nr 1 na cały czas trwania transakcji załóż blokadę dzieloną na tabeli pracowników.
4. W ramach sesji nr 1 wyświetl listę blokad, za które odpowiedzialna jest ta sesja.
5. W ramach sesji nr 2 rozpocznij transakcję.
6. W ramach sesji nr 2 wyświetl wszystkich pracowników.
7. W ramach sesji nr 2 podwyższ o 100 zł pensję wszystkich pracowników.
8. W ramach sesji nr 1 zatwierdź transakcję.
9. W ramach sesji nr 1 wyświetl listę blokad, za które odpowiedzialna jest ta sesja.
10. W ramach sesji nr 2 wycofaj transakcję.
11. W którym momencie udało Ci się podwyższyć pensję wszystkich pracowników w ramach sesji nr 2?

Kod sesji nr1
```sql
SELECT @@SPID
--1
BEGIN TRAN;
--2
SELECT request_session_id, resource_type, request_mode, request_status
FROM sys.dm_tran_locks
WHERE request_session_id = @@SPID;
--3
SELECT * FROM employees WITH (TABLOCK, HOLDLOCK);
--4
SELECT request_session_id, resource_type, request_mode, request_status
FROM sys.dm_tran_locks
WHERE request_session_id = @@SPID;
--8
COMMIT;
--9
SELECT request_session_id, resource_type, request_mode, request_status
FROM sys.dm_tran_locks
WHERE request_session_id = @@SPID;
```

Kod sesji nr2
```sql
SELECT @@SPID;
--5
BEGIN TRAN;
--6
SELECT * FROM employees;
--7
UPDATE employees
SET salary = salary + 100;
--10
ROLLBACK;
```
**Pytanie: W którym momencie udało Ci się podwyższyć pensję wszystkich pracowników w ramach sesji nr 2?**
**Odpowiedz: W momencie zatwierdzenia transkacji w sesji nr 1 (pkt8)**

Lista blokad w sesji nr 1
![Lista blokad w sesji nr 1](zdj4/Zad4_MS_SERVER_pkt4.png)
Wykonanie operacji podwyższenia pensji pracowników w sesji nr2
![Wykonanie operacji podwyższenia pensji pracowników w sesji nr 2](zdj4/Zad4_MS_SERVER_pkt7.png)
Komunikat w sesji nr 2 po zatwierdzeniu transkacji w sesji nr 1
![Komunikat w sesji nr 2 po zatwierdzeniu transkacji w sesji nr 1](zdj4/Zad4_MS_SERVER_pkt8(sesja_nr2).png)

*** Polecenie dla PostgreSQL ***
1. W ramach sesji nr 1 rozpocznij transakcję.
2. W ramach sesji nr 1 wyświetl listę wszystkich blokad.
3. W ramach sesji nr 1 na cały czas trwania transakcji załóż blokadę dzieloną na tabeli stanowisk.
4. W ramach sesji nr 1 wyświetl listę wszystkich blokad.
5. W ramach sesji nr 2 rozpocznij transakcję.
6. W ramach sesji nr 2 wyświetl wszystkie stanowiska.
7. W ramach sesji nr 2 podwyższ o 100 zł maksymalną pensję na wszystkich stanowiskach.
8. W ramach sesji nr 1 zatwierdź transakcję.
9. W ramach sesji nr 2 wycofaj transakcję.
10. W ramach sesji nr 1 wyświetl listę wszystkich blokad.
11. W którym momencie udało Ci się podwyższyć maksymalną pensję na wszystkich stanowiskach w ramach sesji nr 2?

Kod sesji nr1
```sql
SELECT pg_backend_pid() AS id_sesji;
--1
BEGIN TRANSACTION;
--2
SELECT pid, locktype, relation::regclass, mode, granted
FROM pg_locks;
--3
LOCK TABLE jobs IN SHARE MODE;
--4
SELECT pid, locktype, relation::regclass, mode, granted
FROM pg_locks;
--8
COMMIT;
--10
SELECT pid, locktype, relation::regclass, mode, granted
FROM pg_locks;
```

Kod sesji nr2
```sql
SELECT pg_backend_pid() AS id_sesji;
--5
BEGIN TRANSACTION;
--6
SELECT * FROM jobs;
--7
UPDATE jobs
SET max_salary = max_salary + 100;
--9
ROLLBACK;
```
**Pytanie: W którym momencie udało Ci się podwyższyć maksymalną pensję na wszystkich stanowiskach w ramach sesji nr 2?**
**Odpowiedz: W momencie zatwierdzenia transkacji w sesji nr 1 (pkt8)**

Lista blokad w sesji nr 1
![Lista blokad w sesji nr 1](zdj4/Zad4_PostgreSQL_pkt4.png)
Wykonanie operacji podwyższenia maksymalnej pensji na wszystkich stanowiskach w sesji nr2
![Wykonanie operacji podwyższenia maksymalnej pensji na wszystkich stanowiskach w sesji nr2](zdj4/Zad4_PostgreSQL_pkt7.png)
Komunikat w sesji nr 2 po zatwierdzeniu transkacji w sesji nr 1
![Komunikat w sesji nr 2 po zatwierdzeniu transkacji w sesji nr 1](zdj4/Zad4_PostgreSQL_pkt8(sesja_nr2).png)
