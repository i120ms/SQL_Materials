-- 5.5 (baza: sakila)

-- 0.
USE sakila;

-- 1. Aktorzy o imieniu Ed
SELECT * FROM actor WHERE first_name = 'Ed';

-- 2. Nazwisko na D, imię na B lub W
SELECT * FROM actor WHERE last_name LIKE 'D%' AND (first_name LIKE 'B%' OR first_name LIKE 'W%');

-- 3. Filmy pogrupowane wg pierwszej litery tytułu
SELECT LEFT(title, 1) AS litera, COUNT(*) AS liczba_filmow FROM film GROUP BY LEFT(title, 1) ORDER BY litera;

-- 4. Pracownik Mike: imię, nazwisko, adres
SELECT s.first_name, s.last_name, a.address FROM staff s JOIN address a ON s.address_id = a.address_id WHERE s.username = 'Mike';

-- 5. Tytuły wszystkich horrorów
SELECT f.title FROM film f JOIN film_category fc ON f.film_id = fc.film_id JOIN category c ON fc.category_id = c.category_id WHERE c.name = 'Horror';

-- 6. Aktor z największą liczbą filmów (poprawiona spacja przed ORDER BY)
SELECT CONCAT(UCASE(LEFT(a.first_name, 1)), LCASE(SUBSTRING(a.first_name, 2))) AS imie,
CONCAT(UCASE(LEFT(a.last_name, 1)), LCASE(SUBSTRING(a.last_name, 2))) AS nazwisko, 
COUNT(*) AS liczba_filmow FROM film f 
JOIN film_actor fa ON f.film_id = fa.film_id JOIN actor a ON fa.actor_id = a.actor_idGROUP BY a.actor_id ORDER BY liczba_filmow DESC LIMIT 1;

-- 7. Wszystkie miasta + tylko adresy z przypisanym miastem
SELECT c.city_id, c.city, a.address_id, a.address FROM city c LEFT JOIN address a ON c.city_id = a.city_id;

-- Miasta bez żadnego adresu
SELECT c.city_id, c.city FROM city c LEFT JOIN address a ON c.city_id = a.city_id WHERE a.address_id IS NULL;

-- 8. 3 kraje z największą liczbą klientów
SELECT co.country, COUNT(cu.customer_id) AS liczba_klientow FROM customer cu
JOIN address a ON cu.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN country co ON ci.country_id = co.country_id
GROUP BY co.country_id, co.country ORDER BY liczba_klientow DESC LIMIT 3;

-- 9. Liczba i suma transakcji dla krajów z zadania 8
SELECT co.country, COUNT(p.payment_id) AS liczba_transakcji, SUM(p.amount) AS suma_transakcji FROM payment p
JOIN customer cu ON p.customer_id = cu.customer_id
JOIN address a ON cu.address_id = a.address_id
JOIN city ci ON a.city_id = ci.city_id
JOIN country co ON ci.country_id = co.country_id
WHERE co.country_id IN (
    SELECT country_id
    FROM (
        SELECT ci2.country_id
        FROM customer cu2
        JOIN address a2 ON cu2.address_id = a2.address_id
        JOIN city ci2 ON a2.city_id = ci2.city_id
        GROUP BY ci2.country_id
        ORDER BY COUNT(*) DESC
        LIMIT 3
    ) AS top
)
GROUP BY co.country_id, co.country;

-- 10. Mediana płatności dla każdego pracownika
WITH uporzadkowane AS (
    SELECT
        staff_id,
        amount,
        ROW_NUMBER() OVER (PARTITION BY staff_id ORDER BY amount) AS nr,
        COUNT(*) OVER (PARTITION BY staff_id) AS ile
    FROM payment
)
SELECT staff_id, AVG(amount) AS mediana
FROM uporzadkowane
WHERE nr IN (FLOOR((ile + 1) / 2), CEIL((ile + 1) / 2))
GROUP BY staff_id;