-- 5.6
--............ 1. paznokcie.sql
CREATE DATABASE paznokcie CHARACTER SET utf8 COLLATE utf8_polish_ci;
USE paznokcie;

-- tylko dla ważnych klientów (topKlient = 1)
SELECT imie, kolor, cena FROM klienci WHERE topKlient = 1;

-- dla klientów umówionych na dzień 2024-05-23
SELECT imie, cena FROM klienci WHERE DATE(termin) = '2024-05-23';

-- z tabeli klienci oraz nazwę kształtu z tabeli ksztalty dla kształtu "migdał"
SELECT k.imie, k.kolor, ks.ksztalt FROM klienci k JOIN ksztalty ks ON k.ksztalty_id = ks.id WHERE ks.ksztalt = 'migdał';

-- dodanie doplata
ALTER TABLE wzory ADD COLUMN doplata INT;

--............ 2. baza1.sql
CREATE DATABASE islandia CHARACTER SET utf8 COLLATE utf8_unicode_ci; USE islandia;

SELECT idObiekt, plik, nazwa FROM obiekty WHERE panstwo = 'Islandia';

-- z tabeli rodzaje dla obiektu o id 46
SELECT o.plik, o.nazwa, o.nazwaCechy, o.wartoscCechy, o.opis, r.rodzaj FROM obiekty o JOIN rodzaje r ON o.idRodzaj = r.idRodzaj WHERE o.idObiekt = 46;

-- Islandia - identyfikator rodzaju to 10
SELECT nazwa FROM obiekty WHERE panstwo = 'Islandia' AND idRodzaj = 10;

-- z aliasem liczba obiektów
SELECT r.rodzaj, COUNT(o.idObiekt) AS `Liczba obiektów` FROM rodzaje r LEFT JOIN obiekty o ON r.idRodzaj = o.idRodzaj GROUP BY r.idRodzaj, r.rodzaj;

--............ 3. baza.sql
CREATE DATABASE samochody CHARACTER SET utf8 COLLATE utf8_polish_ci;
USE samochody;

SELECT marka, model, cena FROM pojazdy WHERE marka = 'BM' ORDER BY cena DESC LIMIT 15;

-- średnia cena, najdroższy pojazd dla modelu "meta"
SELECT AVG(cena) AS `Średnia cena`, MAX(cena) AS `Maksymalna cena` FROM pojazdy WHERE model = 'meta';

SELECT p.marka, p.model, p.cena, k.nazwa, k.doplata FROM pojazdy p JOIN kolory k ON p.kolor = k.id WHERE p.model = 'alfa';

-- los - dwa dowolne rekordy z tabeli pojazdy i wybierz markę, model i cenę
SELECT marka, model, cena FROM pojazdy ORDER BY RAND() LIMIT 2;

--............ 4. sklep.sql
CREATE DATABASE sklep CHARACTER SET utf8 COLLATE utf8_polish_ci;
USE sklep;

SELECT nazwa FROM towary WHERE promocja = 1;

SELECT cena FROM towary WHERE nazwa = 'Markery 4 szt.';

-- liczba dostarczanych towarów jako liczba_towarow
SELECT d.id, d.nazwa, COUNT(t.id) AS liczba_towarow FROM dostawcy d
LEFT JOIN towary t ON d.id = t.idDostawcy GROUP BY d.id, d.nazwa;

ALTER TABLE dostawcy ADD COLUMN informacje TEXT;

--............ 5. malarz.sql
CREATE DATABASE malarz CHARACTER SET utf8 COLLATE utf8_polish_ci;
USE malarz;

SELECT cena, pojemnosc FROM farby WHERE kolor = 'czerwony';

-- kolor i cena jednego litra farby jako "cena jednostkowa"
SELECT kolor, (cena / pojemnosc) AS `cena jednostkowa` FROM farby;

-- jedynie nazwy kolorów farb i liczbę puszek dla pomieszczenia o id 3
SELECT f.kolor, m.liczba_puszek FROM malowanie m JOIN farby f ON m.id_farby = f.id_farby WHERE m.id_pomieszczenia = 3;

-- widok o nazwie pomieszczeniel dla pomieszczenia o id równym 1
CREATE VIEW pomieszczeniel AS SELECT id_sciany, id_farby, liczba_puszek FROM malowanie WHERE id_pomieszczenia = 1;