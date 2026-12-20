# Zadanie domowe 3

**Grupa** IAS_MK_pn_14:15_03

**Autorzy**

- Krzysztof Kata (254776)
- Patryk Nagórka (254825)
- Jakub Żmijowski (254919)

<div style="break-after: page; page-break-after: always;"></div>

## Microsoft SQL Server

### Zadanie 1

1. Przygotuj skrypt nr 1:

   - Rozpocznij transakcję.
   - Zadeklaruj zmienną o nazwie salary.
   - Przypisz jej wartość pensji pracownika o identyfikatorze równym 100.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Obniż o 1000 zł wartość zmiennej salary.
   - Ustaw pensję pracownika o identyfikatorze równym 100 na wartość zmiennej salary.
   - Wyświetl wartość zmiennej salary.
   - Zatwierdź transakcję.

2. Przygotuj skrypt nr 2:

   - Rozpocznij transakcję.
   - Zadeklaruj zmienną o nazwie salary.
   - Przypisz jej wartość pensji pracownika o identyfikatorze równym 100.
   - Obniż o 2000 zł wartość zmiennej salary.
   - Ustaw pensję pracownika o identyfikatorze równym 100 na wartość zmiennej salary.
   - Wyświetl wartość zmiennej salary.
   - Zatwierdź transakcję.

3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2 w ramach dwóch różnych sesji.
4. Wyświetl pensję pracownika o identyfikatorze równym 100.
5. Jakie zjawisko zaprezentowano w tym zadaniu?
6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?

**Skrypt 1 - sesja 1**

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRANSACTION;

DECLARE @salary NUMERIC(8, 2);
SELECT @salary = salary FROM employees WHERE employee_id = 100;
WAITFOR DELAY '00:00:15';
SET @salary = @salary - 1000;
UPDATE employees SET salary = @salary WHERE employee_id = 100;
SELECT @salary AS salary;

COMMIT;
```

![SQL Server, sesja 1 - 23 000 zł](zadanie-1/zdjecia/sql-server-sesja-1.png)

**Skrypt 2 - sesja 2, podczas przerwy w skrypcie 1**

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRANSACTION;

DECLARE @salary NUMERIC(8, 2);
SELECT @salary = salary FROM employees WHERE employee_id = 100;
SET @salary = @salary - 2000;
UPDATE employees SET salary = @salary WHERE employee_id = 100;
SELECT @salary AS salary;

COMMIT;
```

![SQL Server, sesja 2 - 22 000 zł](zadanie-1/zdjecia/sql-server-sesja-2.png)

**Odczyt po obu skryptach**

```sql
SELECT salary FROM employees WHERE employee_id = 100;
```

![SQL Server, końcowa pensja - 23 000 zł](zadanie-1/zdjecia/sql-server-wynik.png)

**Odpowiedź**

Utracona aktualizacja. Skrypt 1 nadpisuje zmianę skryptu 2, więc pensja spada o 1000 zł. Minimalny poziom izolacji to `REPEATABLE READ`.

### Zadanie 2

1. Przygotuj skrypt nr 1:

   - Rozpocznij transakcję.
   - Wyświetl pensję pracownika o identyfikatorze równym 100.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Wyświetl pensję pracownika o identyfikatorze równym 100.
   - Zatwierdź transakcję.

2. Przygotuj skrypt nr 2:

   - Rozpocznij transakcję.
   - Podwyższ o 1000 zł pensję pracownika o identyfikatorze równym 100.
   - Zatwierdź transakcję.

3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2 w ramach dwóch różnych sesji.
4. Wyświetl pensję pracownika o identyfikatorze równym 100.
5. Jakie zjawisko zaprezentowano w tym zadaniu?
6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?

**Skrypt 1 - sesja 1**

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRANSACTION;

SELECT salary FROM employees WHERE employee_id = 100;
WAITFOR DELAY '00:00:15';
SELECT salary FROM employees WHERE employee_id = 100;

COMMIT;
```

![SQL Server, sesja 1 - pierwszy odczyt 23 000 zł, drugi 24 000 zł](zadanie-2/zdjecia/sql-server-sesja-1.png)

**Skrypt 2 - sesja 2, podczas przerwy w skrypcie 1**

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;
BEGIN TRANSACTION;

UPDATE employees SET salary = salary + 1000 WHERE employee_id = 100;

COMMIT;
```

![SQL Server, sesja 2 - komunikat o aktualizacji jednego wiersza](zadanie-2/zdjecia/sql-server-sesja-2.png)

**Odczyt po obu skryptach**

```sql
SELECT salary FROM employees WHERE employee_id = 100;
```

![SQL Server, odczyt końcowy - 24 000 zł](zadanie-2/zdjecia/sql-server-wynik.png)

**Odpowiedź**

Niepowtarzalny odczyt. W tej samej transakcji pierwszy odczyt zwrócił 23 000 zł, a drugi 24 000 zł po zatwierdzeniu podwyżki przez sesję 2. Minimalny poziom izolacji, który temu zapobiega, to `REPEATABLE READ`.

### Zadanie 3

1. Przygotuj skrypt nr 1:

   - Rozpocznij transakcję.
   - Wyświetl wszystkich pracowników, którzy zostali zatrudnieni w grudniu.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Wyświetl wszystkich pracowników, którzy zostali zatrudnieni w grudniu.
   - Zatwierdź transakcję.

   #### Skrypt1
   ```sql
      BEGIN TRANSACTION;
      SELECT e.employee_id, e.first_name, e.last_name, e.hire_date
      FROM employees e
      WHERE MONTH(e.hire_date) = 12;
      WAITFOR DELAY '00:00:15';
      SELECT e.employee_id, e.first_name, e.last_name, e.hire_date 
      FROM employees e
      WHERE MONTH(e.hire_date) = 12;
      COMMIT TRANSACTION;
   ```


2. Przygotuj skrypt nr 2:

   - Rozpocznij transakcję.
   - Dodaj nowego pracownika, który został zatrudniony 1 grudnia 2026 roku.
   - Zatwierdź transakcję.

   #### Skrypt2
   ```sql
      BEGIN TRANSACTION;
      INSERT INTO employees (employee_id, first_name, last_name, email, phone_number, hire_date, job_id,  salary, commission_pct, manager_id, department_id)
      VALUES (242, 'Błażej', 'Skrzypas', 'skrzypas@chlop. pl', '600200100', CONVERT(DATE, '01-12-2026', 105), 'PU_MAN', 16000, NULL, 100, 30);
      COMMIT TRANSACTION;
   ```


3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2.<br>
![Wynik 1](zadanie-3/zdjecia/screen1sql.png)<br>
![Wynik 2](zadanie-3/zdjecia/screen2sql.png)


4. Wyświetl wszystkich pracowników, którzy zostali zatrudnieni w grudniu.
   ```sql
      SELECT e.employee_id, e.first_name, e.last_name, e.hire_date 
      FROM employees e
      WHERE MONTH(e.hire_date) = 12;
   ```
![Wynik 3](zadanie-3/zdjecia/screen3sql.png)


5. Jakie zjawisko zaprezentowano w tym zadaniu?<br>
W tym zadaniu zaprezentowno tak zwany "Phantom read", który polega na tym że w trakcie jednej tranzakcji dwa takie same zapytania zwracają różne wyniki, bo dane w trakcie zostają zmienione przez inną tranzakcję.


6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?<br>
Na poziomie "SNAPSHOT ISOLATION".


### Zadanie 4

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

**Sesja 1**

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

**Sesja 2**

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

**Wyniki**

![Lista blokad w sesji nr 1](zadanie-4/zdjecia/Zad4/zdj4/Zad4_MS_SERVER_pkt4.png)

![Wykonanie operacji podwyższenia pensji pracowników w sesji nr 2](zadanie-4/zdjecia/Zad4/zdj4/Zad4_MS_SERVER_pkt7.png)

![Komunikat w sesji nr 2 po zatwierdzeniu transakcji w sesji nr 1](zadanie-4/zdjecia/Zad4/zdj4/Zad4_MS_SERVER_pkt8(sesja_nr2).png)

**Odpowiedź**

Aktualizacja w sesji 2 wykonała się po zatwierdzeniu transakcji w sesji 1 (punkt 8), gdy została zwolniona blokada dzielona.

### Zadanie 5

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

**Sesja 1**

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

**Sesja 2**

```sql
SELECT @@SPID;
--6
BEGIN TRAN;
--7
SELECT * FROM employees;
--10
COMMIT;
```

**Wyniki**

![Lista blokad w sesji nr 1](zadanie-5/zdjecia/Zad5/zdj5/Zad5_MS_SERVER_pkt4.png)

![Wykonanie polecenia wyświetlenie pracowników w sesji 2](zadanie-5/zdjecia/Zad5/zdj5/Zad5_MS_SERVER_pkt7.png)

![Wyświetlenie pracowników w sesji nr 2 po wycofaniu transakcji w sesji nr 1](zadanie-5/zdjecia/Zad5/zdj5/Zad5_MS_SERVER_pkt8(sesja_nr2).png)

**Odpowiedź**

Odczyt w sesji 2 wykonał się po wycofaniu transakcji w sesji 1 (punkt 8), gdy została zwolniona blokada wyłączna.

### Zadanie 6

1. Przygotuj skrypt nr 1:

   - Rozpocznij transakcję.
   - Ustaw maksymalną pensję na stanowisku President na 30000 zł.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Ustaw pensję pracownika o identyfikatorze równym 100 na 30000 zł.
   - Zatwierdź transakcję.

    #### Skrypt1
    ```sql
        BEGIN TRANSACTION;
        UPDATE jobs SET max_salary = 30000 
        WHERE job_title LIKE 'President';
        WAITFOR DELAY '00:00:15';
        UPDATE employees SET salary = 30000
        WHERE employee_id = 100;
        COMMIT TRANSACTION;
    ```


2. Przygotuj skrypt nr 2:

   - Rozpocznij transakcję.
   - Ustaw pensję pracownika o identyfikatorze równym 100 na 30000 zł.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Ustaw maksymalną pensję na stanowisku President na 30000 zł.
   - Zatwierdź transakcję.

    #### Skrypt1
    ```sql
        BEGIN TRANSACTION;
        UPDATE employees SET salary = 30000
        WHERE employee_id = 100;
        WAITFOR DELAY '00:00:15';
        UPDATE jobs SET max_salary = 30000 
        WHERE job_title LIKE 'President';
        COMMIT TRANSACTION;
    ```
    

3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2 w ramach dwóch różnych sesji.
4. Poczekaj, aż zostanie wyświetlony odpowiedni komunikat.<br>
![Wynik 1](zadanie-6/zdjecia/screen1sql.png)<br>
![Wynik 2](zadanie-6/zdjecia/screen2sql.png)


5. Jakie zjawisko zaprezentowano w tym zadaniu?<br>
W tym zadaniu zaprezentowano zakleszczenie (deadlock), polega na tym że conajmniej 2 tranzakcje blokują sobie zasoby, które są wymagane do ich zakończenia przez co oczekuja na ich zwolnienie w nieskończoność. W tym przypadku SQL server przerwał to wycofując drugą tranzakcję.


6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?<br>
Na każdym poziomie może dość do zakleszczenia, bo żaden poziom izolacji nie rozwiązuje tego problemu.

## PostgreSQL

### Zadanie 1

1. Przygotuj skrypt nr 1:

   - Rozpocznij transakcję.
   - Zadeklaruj zmienną o nazwie salary.
   - Przypisz jej wartość maksymalnej pensji na stanowisku Programmer.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Obniż o 1000 zł wartość zmiennej salary.
   - Ustaw maksymalną pensję na stanowisku Programmer na wartość zmiennej salary.
   - Wyświetl wartość zmiennej salary.
   - Zatwierdź transakcję.

2. Przygotuj skrypt nr 2:

   - Rozpocznij transakcję.
   - Zadeklaruj zmienną o nazwie salary.
   - Przypisz jej wartość maksymalnej pensji na stanowisku Programmer.
   - Obniż o 2000 zł wartość zmiennej salary.
   - Ustaw maksymalną pensję na stanowisku Programmer na wartość zmiennej salary.
   - Wyświetl wartość zmiennej salary.
   - Zatwierdź transakcję.

3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2 w ramach dwóch różnych sesji.
4. Wyświetl maksymalną pensję na stanowisku Programmer.
5. Jakie zjawisko zaprezentowano w tym zadaniu?
6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?

**Skrypt 1 - sesja 1**

```sql
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;

DO $$
DECLARE salary jobs.max_salary%TYPE;
BEGIN
    SELECT max_salary INTO salary FROM jobs WHERE job_title = 'Programmer';
    PERFORM pg_sleep(15);
    salary = salary - 1000;
    UPDATE jobs SET max_salary = salary WHERE job_title = 'Programmer';
    RAISE NOTICE 'salary: %', salary;
END;
$$;

COMMIT;
```

![PostgreSQL, sesja 1 - 9000 zł](zadanie-1/zdjecia/postgresql-sesja-1.png)

**Skrypt 2 - sesja 2, podczas przerwy w skrypcie 1**

```sql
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
```

![PostgreSQL, sesja 2 - 8000 zł](zadanie-1/zdjecia/postgresql-sesja-2.png)

**Odczyt po obu skryptach**

```sql
SELECT max_salary FROM jobs WHERE job_title = 'Programmer';
```

![PostgreSQL, końcowa maksymalna pensja - 9000 zł](zadanie-1/zdjecia/postgresql-wynik.png)

**Odpowiedź**

Utracona aktualizacja. Skrypt 1 nadpisuje zmianę skryptu 2, więc maksymalna pensja spada o 1000 zł. Minimalny poziom izolacji to `REPEATABLE READ`.

### Zadanie 2

1. W ramach sesji nr 1 rozpocznij transakcję.
2. W ramach sesji nr 1 wyświetl maksymalną pensję na stanowisku Programmer.
3. W ramach sesji nr 2 rozpocznij transakcję.
4. W ramach sesji nr 2 podwyższ o 1000 zł maksymalną pensję na stanowisku Programmer.
5. W ramach sesji nr 2 zatwierdź transakcję.
6. W ramach sesji nr 1 wyświetl maksymalną pensję na stanowisku Programmer.
7. W ramach sesji nr 1 zatwierdź transakcję.
8. W ramach sesji nr 1 wyświetl maksymalną pensję na stanowisku Programmer.
9. Jakie zjawisko zaprezentowano w tym zadaniu?
10. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?

**Sesja 1 - pierwszy odczyt**

```sql
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT max_salary FROM jobs WHERE job_title = 'Programmer';
```

![Sesja 1 - pierwszy odczyt, 9000 zł](zadanie-2/zdjecia/postgresql-pierwszy-odczyt.png)

**Sesja 2 - aktualizacja**

```sql
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
UPDATE jobs SET max_salary = max_salary + 1000 WHERE job_title = 'Programmer';
COMMIT;
```

![Sesja 2 - zatwierdzenie podwyżki o 1000 zł](zadanie-2/zdjecia/postgresql-aktualizacja.png)

**Sesja 1 - odczyt przed i po zatwierdzeniu**

```sql
SELECT max_salary FROM jobs WHERE job_title = 'Programmer';
COMMIT;
SELECT max_salary FROM jobs WHERE job_title = 'Programmer';
```

![Sesja 1 - drugi odczyt przed zatwierdzeniem, 10 000 zł](zadanie-2/zdjecia/postgresql-drugi-odczyt.png)

![Sesja 1 - odczyt po zatwierdzeniu, 10 000 zł](zadanie-2/zdjecia/postgresql-odczyt-po-commit.png)

**Odpowiedź**

Niepowtarzalny odczyt. Drugi odczyt w tej samej transakcji pokazuje maksymalną pensję wyższą o 1000 zł. Minimalny poziom izolacji to `REPEATABLE READ`.

### Zadanie 3

1. W ramach sesji nr 1 rozpocznij transakcję.
```sql
    BEGIN;
```

2. W ramach sesji nr 1 wyświetl wszystkie stanowiska, na których minimalna pensja wynosi 2500 zł.
```sql
    SELECT job_id, job_title, min_salary, max_salary FROM jobs
    WHERE min_salary = 2500;
```
![Wynik 1](zadanie-3/zdjecia/screen1postgre.png)

3. W ramach sesji nr 2 rozpocznij transakcję.
```sql
    BEGIN;
```

4. W ramach sesji nr 2 dodaj nowe stanowisko, na którym minimalna pensja wynosi 2500 zł.
```sql
    INSERT INTO jobs(job_id, job_title, min_salary, max_salary)
    VALUES ('WI_ELKI', 'Gym Consultation', 2500, 10000);
```
![Wynik 2](zadanie-3/zdjecia/screen2postgre.png)

5. W ramach sesji nr 2 zatwierdź transakcję.
```sql
    COMMIT;
```

6. W ramach sesji nr 1 wyświetl wszystkie stanowiska, na których minimalna pensja wynosi 2500 zł.
```sql
    SELECT job_id, job_title, min_salary, max_salary FROM jobs
    WHERE min_salary = 2500;
```
![Wynik 3](zadanie-3/zdjecia/screen3postgre.png)

7. W ramach sesji nr 1 zatwierdź transakcję.
```sql
    COMMIT;
```

8. W ramach sesji nr 1 wyświetl wszystkie stanowiska, na których minimalna pensja wynosi 2500 zł.
```sql
    SELECT job_id, job_title, min_salary, max_salary FROM jobs
    WHERE min_salary = 2500;
```
![Wynik 4](zadanie-3/zdjecia/screen4postgre.png)

9. Jakie zjawisko zaprezentowano w tym zadaniu?<br>
W tym zadaniu zaprezentowno tak zwany "Phantom read", który polega na tym że w trakcie jednej tranzakcji dwa takie same zapytania zwracają różne wyniki, bo dane w trakcie zostają zmienione przez inną tranzakcję.

10. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?<br>
Na poziomie "REPEATABLE READ".

### Zadanie 4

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

**Sesja 1**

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

**Sesja 2**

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

**Wyniki**

![Lista blokad w sesji nr 1](zadanie-4/zdjecia/Zad4/zdj4/Zad4_PostrgeSQL_pkt4.png)

![Wykonanie operacji podwyższenia maksymalnej pensji na wszystkich stanowiskach w sesji 2](zadanie-4/zdjecia/Zad4/zdj4/Zad4_PostgreSQL_pkt7.png)

![Komunikat w sesji nr 2 po zatwierdzeniu transakcji w sesji nr 1](zadanie-4/zdjecia/Zad4/zdj4/Zad4_PostgreSQL_pkt8(sesja_nr2).png)

**Odpowiedź**

Aktualizacja w sesji 2 wykonała się po zatwierdzeniu transakcji w sesji 1 (punkt 8), gdy została zwolniona blokada SHARE.

### Zadanie 5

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

**Sesja 1**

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

**Sesja 2**

```sql
SELECT pg_backend_pid() AS id_sesji;
--6
BEGIN TRANSACTION;
--7
SELECT * FROM jobs;
--9
COMMIT;
```

**Wyniki**

![Lista blokad w sesji nr 1](zadanie-5/zdjecia/Zad5/zdj5/Zad5_PostgreSQL_pkt4.png)

![Wykonanie operacji podwyższenia maksymalnej pensji dla wszystkich stanowisk w sesji nr 1](zadanie-5/zdjecia/Zad5/zdj5/Zad5_PostgreSQL_pkt5.png)

![Wyświetlenie stanowisk w sesji nr 2](zadanie-5/zdjecia/Zad5/zdj5/Zad5_PostgreSQL_pkt7.png)

![Lista blokad w sesji nr 1](zadanie-5/zdjecia/Zad5/zdj5/Zad5_PostgreSQL_pkt10.png)

**Odpowiedź**

Odczyt w sesji 2 wykonał się od razu w punkcie 7. Blokada EXCLUSIVE pozwala na zwykły SELECT.

### Zadanie 6

1. Przygotuj skrypt nr 1:

   - Rozpocznij transakcję.
   - Ustaw minimalną pensję na stanowisku Programmer na 5000 zł.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Ustaw pensję pracownika o identyfikatorze równym 103 na 5000 zł.
   - Zatwierdź transakcję.

    #### Skrypt1
    ```sql
        BEGIN;
        UPDATE jobs SET min_salary = 5000 
        WHERE job_title LIKE 'Programmer';
        SELECT pg_sleep(15);
        UPDATE employees SET salary = 5000 
        WHERE employee_id = 103;
        COMMIT;
    ```

2. Przygotuj skrypt nr 2:

   - Rozpocznij transakcję.
   - Ustaw pensję pracownika o identyfikatorze równym 103 na 5000 zł.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Ustaw minimalną pensję na stanowisku Programmer na 5000 zł.
   - Zatwierdź transakcję.

   #### Skrypt2
    ```sql
        BEGIN;
        UPDATE employees SET salary = 5000 
        WHERE employee_id = 103;
        SELECT pg_sleep(15);
        UPDATE jobs SET min_salary = 5000 
        WHERE job_title LIKE 'Programmer';
        COMMIT;
    ```

3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2 w ramach dwóch różnych sesji.
4. Poczekaj, aż zostanie wyświetlony odpowiedni komunikat.

![Wynik 1](zadanie-6/zdjecia/screen1postgre.png)
![Wynik 2](zadanie-6/zdjecia/screen2postgre.png)

5. Jakie zjawisko zaprezentowano w tym zadaniu?<br>
Wystąpiło zakleszczenie. Każda transakcja czekała na zasób zablokowany przez drugą. PostgreSQL przerwał drugą transakcję i zgłosił błąd `40P01`. Pierwsza zakończyła się poleceniem `COMMIT`.

6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?<br>
Na każdym poziomie może dość do zakleszczenia, bo żaden poziom izolacji nie rozwiązuje tego problemu.
