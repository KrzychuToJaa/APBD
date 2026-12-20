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

![Wynik 1](zdjecia/screen1postgre.png)
![Wynik 2](zdjecia/screen2postgre.png)

5. Jakie zjawisko zaprezentowano w tym zadaniu?
W tym zadaniu zaprezentowano zakleszczenie (deadlock), polega na tym że conajmniej 2 tranzakcje blokują sobie zasoby, które są wymagane do ich zakończenia przez co oczekuja na ich zwolnienie w nieskończoność. W tym przypadku SQL server przerwał to wycofując drugą tranzakcję.

6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?
Na każdym poziomie może dość do zakleszczenia, bo żaden poziom izolacji nie rozwiązuje tego problemu.