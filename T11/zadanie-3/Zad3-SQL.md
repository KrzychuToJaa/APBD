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


3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2.
![Wynik 1](zdjecia/screen1sql.png)
![Wynik 2](zdjecia/screen2sql.png)


4. Wyświetl wszystkich pracowników, którzy zostali zatrudnieni w grudniu.
   ```sql
      SELECT e.employee_id, e.first_name, e.last_name, e.hire_date
      FROM employees e
      WHERE MONTH(e.hire_date) = 12;
   ```
![Wynik 3](zdjecia/screen3sql.png)


5. Jakie zjawisko zaprezentowano w tym zadaniu?
W tym zadaniu zaprezentowno tak zwany "Phantom read", który polega na tym że w trakcie jednej tranzakcji dwa takie same zapytania zwracają różne wyniki, bo dane w trakcie zostają zmienione przez inną tranzakcję.


6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?
Na poziomie "SNAPSHOT ISOLATION".



