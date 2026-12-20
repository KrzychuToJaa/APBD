1. W ramach sesji nr 1 rozpocznij transakcję.
```sql
    BEGIN;
```

2. W ramach sesji nr 1 wyświetl wszystkie stanowiska, na których minimalna pensja wynosi 2500 zł.
```sql
    SELECT job_id, job_title, min_salary, max_salary FROM jobs
    WHERE min_salary = 2500;
```
![Wynik 1](zdjecia/screen1postgre.png)

3. W ramach sesji nr 2 rozpocznij transakcję.
```sql
    BEGIN;
```

4. W ramach sesji nr 2 dodaj nowe stanowisko, na którym minimalna pensja wynosi 2500 zł.
```sql
    INSERT INTO jobs(job_id, job_title, min_salary, max_salary)
    VALUES ('WI_ELKI', 'Gym Consultation', 2500, 10000);
```
![Wynik 2](zdjecia/screen2postgre.png)

5. W ramach sesji nr 2 zatwierdź transakcję.
```sql
    COMMIT;
```

6. W ramach sesji nr 1 wyświetl wszystkie stanowiska, na których minimalna pensja wynosi 2500 zł.
```sql
    SELECT job_id, job_title, min_salary, max_salary FROM jobs
    WHERE min_salary = 2500;
```
![Wynik 3](zdjecia/screen3postgre.png)

7. W ramach sesji nr 1 zatwierdź transakcję.
```sql
    COMMIT;
```

8. W ramach sesji nr 1 wyświetl wszystkie stanowiska, na których minimalna pensja wynosi 2500 zł.
```sql
    SELECT job_id, job_title, min_salary, max_salary FROM jobs
    WHERE min_salary = 2500;
```
![Wynik 4](zdjecia/screen4postgre.png)

9. Jakie zjawisko zaprezentowano w tym zadaniu?
W tym zadaniu zaprezentowno tak zwany "Phantom read", który polega na tym że w trakcie jednej tranzakcji dwa takie same zapytania zwracają różne wyniki, bo dane w trakcie zostają zmienione przez inną tranzakcję.

10. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?
Na poziomie "REPEATABLE READ".