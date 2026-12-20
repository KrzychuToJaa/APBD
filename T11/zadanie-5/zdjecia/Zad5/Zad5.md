
# Zadanie 5
*** Polecenie dla SQL Server ***
1. W ramach sesji nr 1 rozpocznij transakcję.
2. W ramach sesji nr 1 wyświetl listę blokad, za które odpowiedzialna jest ta sesja.
3. W ramach sesji nr 1 na cały czas trwania transakcji załóż blokadę wyłączną na tabeli pracowników.
4. W ramach sesji nr 1 wyświetl listę blokad, za które odpowiedzialna jest ta sesja.
5. W ramach sesji nr 1 podwyższ o 100 zł pensję wszystkich pracowników.
6. W ramach sesji nr 2 rozpocznij transakcję.
7. W ramach sesji nr 2 wyświetl wszystkich pracowników.
8. W ramach sesji nr 1 wycofaj transakcję.
9. W ramach sesji nr 1 wyświetl listę blokad, za które odpowiedzialna jest ta sesja.
10. W ramach sesji nr 2 zatwierdź transakcję.
11. W którym momencie udało Ci się wyświetlić wszystkich pracowników w ramach sesji nr 2? 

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
SELECT * FROM employees WITH (TABLOCKX);
--4
SELECT request_session_id, resource_type, request_mode, request_status
FROM sys.dm_tran_locks
WHERE request_session_id = @@SPID;
--5
UPDATE employees
SET salary = salary + 100;
--8
ROLLBACK;
--9
SELECT request_session_id, resource_type, request_mode, request_status
FROM sys.dm_tran_locks
WHERE request_session_id = @@SPID;
```

Kod sesji nr2
```sql
SELECT @@SPID;
--6
BEGIN TRAN;
--7
SELECT * FROM employees;
--10
COMMIT;
```

**Pytanie: W którym momencie udało Ci się wyświetlić wszystkich pracowników w ramach sesji nr 2?**
**Odpowiedz: W momencie wycofaniu transakcji w sesji nr 1 (pkt8)**

Lista blokad w sesji nr 1
![Lista blokad w sesji nr 1](zdj5/Zad5_MS_SERVER_pkt4.png)
Wykonanie polecenia wyświetlenie pracowników w sesji nr2
![Wykonanie polecenia wyświetlenie pracowników w sesji nr2](zdj5/Zad5_MS_SERVER_pkt7.png)
Wyświetlenie pracowników w sesji nr 2 po wycofaniu transkacji w sesji nr 1
![Wyświetlenie pracowników w sesji nr 2 po wycofaniu transkacji w sesji nr 1](zdj5/Zad5_MS_SERVER_pkt8(sesja_nr2).png)

*** Polecenie dla PostgreSQL ***
1. W ramach sesji nr 1 rozpocznij transakcję.
2. W ramach sesji nr 1 wyświetl listę wszystkich blokad.
3. W ramach sesji nr 1 na cały czas trwania transakcji załóż blokadę wyłączną na tabeli stanowisk.
4. W ramach sesji nr 1 wyświetl listę wszystkich blokad.
5. W ramach sesji nr 1 podwyższ o 100 zł maksymalną pensję na wszystkich stanowiskach.
6. W ramach sesji nr 2 rozpocznij transakcję.
7. W ramach sesji nr 2 wyświetl wszystkie stanowiska.
8. W ramach sesji nr 1 wycofaj transakcję.
9. W ramach sesji nr 2 zatwierdź transakcję.
10. W ramach sesji nr 1 wyświetl listę wszystkich blokad.
11. W którym momencie udało Ci się wyświetlić wszystkie stanowiska w ramach sesji nr 2?

Kod sesji nr1
```sql
SELECT pg_backend_pid() AS id_sesji;
--1
BEGIN TRANSACTION;
--2
SELECT pid, locktype, relation::regclass, mode, granted
FROM pg_locks;
--3
LOCK TABLE jobs IN EXCLUSIVE MODE;
--4
SELECT pid, locktype, relation::regclass, mode, granted
FROM pg_locks;
--5
UPDATE jobs
SET max_salary = max_salary + 100;
--8
ROLLBACK;
--10
SELECT pid, locktype, relation::regclass, mode, granted
FROM pg_locks;
```

Kod sesji nr2
```sql
SELECT pg_backend_pid() AS id_sesji;
--6
BEGIN TRANSACTION;
--7
SELECT * FROM jobs;
--9
COMMIT;
```
**Pytanie: W którym momencie udało Ci się wyświetlić wszystkie stanowiska w ramach sesji nr 2?**
**Odpowiedz: Wyświetlenie stanowisk w sesji nr 2 udało się od razu w kroku 7, bo tryb EXCLUSIVE nie blokuje zwykłego  zapytania SELECT**

Lista blokad w sesji nr 1
![Lista blokad w sesji nr 1](zdj5/Zad5_PostgreSQL_pkt4.png)
Wykonanie operacji podwyższenia maksymalnej pencji dla wszystkich stanowisk w sesji nr1
![Wykonanie operacji podwyższenia maksymalnej pencji dla wszystkich stanowisk w sesji nr 1](zdj5/Zad5_MS_SERVER_pkt5.png)
Wyświetlenie wszytskich stanowisk w sesji nr 2
![Wyświetlenie pracowników w sesji nr 2 po wycofaniu transkacji w sesji nr 1](zdj5/Zad5_MS_SERVER_pkt7.png)
Lista blokad w sesji nr 1 po zakończeniu transakcji
![Lista blokad w sesji nr 1](zdj5/Zad5_PostgreSQL_pkt10.png)