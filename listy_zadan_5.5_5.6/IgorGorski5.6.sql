-- 5.6
-- 1. paznokcie.sql
CREATE DATABASE paznokcie CHARACTER SET utf8 COLLATE utf8_polish_ci;
USE paznokcie;

-- tylko dla ważnych klientów (topKlient = 1)
SELECT imie, kolor, cena
FROM klienci
WHERE topKlient = 1;

-- dla klientów umówionych na dzień 2024-05-23
SELECT imie, cena
FROM klienci
WHERE DATE(termin) = '2024-05-23';

-- z tabeli klienci oraz nazwę kształtu z tabeli ksztalty dla kształtu "migdał"
SELECT k.imie, k.kolor, ks.ksztalt
FROM klienci k
JOIN ksztalty ks ON k.ksztalty_id = ks.id
WHERE ks.ksztalt = 'migdał';

-- dodanie doplata
ALTER TABLE wzory
ADD COLUMN doplata INT;

-- 2. baza1.sql
-- 3. baza.sql
-- 4. sklep.sql
-- 5. malarz.sql