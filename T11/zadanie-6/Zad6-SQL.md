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
4. Poczekaj, aż zostanie wyświetlony odpowiedni komunikat.
![Wynik 1](zdjecia/screen1sql.png)
![Wynik 2](zdjecia/screen2sql.png)


5. Jakie zjawisko zaprezentowano w tym zadaniu?
W tym zadaniu zaprezentowano zakleszczenie (deadlock), polega na tym że conajmniej 2 tranzakcje blokują sobie zasoby, które są wymagane do ich zakończenia przez co oczekuja na ich zwolnienie w nieskończoność. W tym przypadku SQL server przerwał to wycofując drugą tranzakcję.


6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?
Na każdym poziomie może dość do zakleszczenia, bo żaden poziom izolacji nie rozwiązuje tego problemu.