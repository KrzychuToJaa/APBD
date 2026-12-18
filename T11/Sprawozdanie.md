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

### Zadanie 3

1. Przygotuj skrypt nr 1:

   - Rozpocznij transakcję.
   - Wyświetl wszystkich pracowników, którzy zostali zatrudnieni w grudniu.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Wyświetl wszystkich pracowników, którzy zostali zatrudnieni w grudniu.
   - Zatwierdź transakcję.

2. Przygotuj skrypt nr 2:

   - Rozpocznij transakcję.
   - Dodaj nowego pracownika, który został zatrudniony 1 grudnia 2026 roku.
   - Zatwierdź transakcję.

3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2.
4. Wyświetl wszystkich pracowników, którzy zostali zatrudnieni w grudniu.
5. Jakie zjawisko zaprezentowano w tym zadaniu?
6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?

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

### Zadanie 6

1. Przygotuj skrypt nr 1:

   - Rozpocznij transakcję.
   - Ustaw maksymalną pensję na stanowisku President na 30000 zł.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Ustaw pensję pracownika o identyfikatorze równym 100 na 30000 zł.
   - Zatwierdź transakcję.

2. Przygotuj skrypt nr 2:

   - Rozpocznij transakcję.
   - Ustaw pensję pracownika o identyfikatorze równym 100 na 30000 zł.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Ustaw maksymalną pensję na stanowisku President na 30000 zł.
   - Zatwierdź transakcję.

3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2 w ramach dwóch różnych sesji.
4. Poczekaj, aż zostanie wyświetlony odpowiedni komunikat.
5. Jakie zjawisko zaprezentowano w tym zadaniu?
6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?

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

### Zadanie 3

1. W ramach sesji nr 1 rozpocznij transakcję.
2. W ramach sesji nr 1 wyświetl wszystkie stanowiska, na których minimalna pensja wynosi 2500 zł.
3. W ramach sesji nr 2 rozpocznij transakcję.
4. W ramach sesji nr 2 dodaj nowe stanowisko, na którym minimalna pensja wynosi 2500 zł.
5. W ramach sesji nr 2 zatwierdź transakcję.
6. W ramach sesji nr 1 wyświetl wszystkie stanowiska, na których minimalna pensja wynosi 2500 zł.
7. W ramach sesji nr 1 zatwierdź transakcję.
8. W ramach sesji nr 1 wyświetl wszystkie stanowiska, na których minimalna pensja wynosi 2500 zł.
9. Jakie zjawisko zaprezentowano w tym zadaniu?
10. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?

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

### Zadanie 6

1. Przygotuj skrypt nr 1:

   - Rozpocznij transakcję.
   - Ustaw minimalną pensję na stanowisku Programmer na 5000 zł.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Ustaw pensję pracownika o identyfikatorze równym 103 na 5000 zł.
   - Zatwierdź transakcję.

2. Przygotuj skrypt nr 2:

   - Rozpocznij transakcję.
   - Ustaw pensję pracownika o identyfikatorze równym 103 na 5000 zł.
   - Wstrzymaj wykonanie skryptu na 15 sekund.
   - Ustaw minimalną pensję na stanowisku Programmer na 5000 zł.
   - Zatwierdź transakcję.

3. Uruchom skrypt nr 1 i zaraz po nim skrypt nr 2 w ramach dwóch różnych sesji.
4. Poczekaj, aż zostanie wyświetlony odpowiedni komunikat.
5. Jakie zjawisko zaprezentowano w tym zadaniu?
6. Na jakim minimalnym poziomie izolacji nie mogłoby dojść do jego wystąpienia?
