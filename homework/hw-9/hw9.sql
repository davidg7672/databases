/*======================================================================
 * 
 *  NAME:    David Sosa
 *  ASSIGN:  HW-9
 *  COURSE:  CPSC 321, Fall 2025
 *  DESC:    SQL queries demonstrating subqueries and advanced filtering
 * 
 *======================================================================*/

-- (1)
-- Find films that are the longest in length with above average replacement cost
SELECT f.film_id, f.title, f.length, f.replacement_cost
FROM film f
WHERE f.length = (SELECT MAX(length) FROM film) and
      replacement_cost > (SELECT AVG(replacement_cost) FROM film);

-- 2
SELECT f.film_id, f.title, f.length
FROM film f
WHERE f.rating = 'PG-13' AND
    f.length = (SELECT MAX(length)
                FROM film
                WHERE rating = 'PG-13');
-- 3
SELECT f.film_id, f.title, COUNT(*) as num_rentals
FROM film_category fc
    JOIN film USING (film_id)
    JOIN category USING (category_id)
    JOIN inventory i USING (film_id)
    JOIN rental r USING (inventory_id)
WHERE f.rating = 'G' AND
    c.name = 'Action'
GROUP BY f.film_id, f.title
HAVING COUNT(*) >= 15
ORDER BY num_rentals DESC, f.title ASC;

-- 4
SELECT
    COUNT(*) as num_appearance,
    a.actor_id,
    a.last_name,
    a.first_name
FROM film_actor fa
    JOIN film f USING (film_id)
    JOIN actor a USING (actor_id)
    JOIN film_category fc USING (film_id)
    JOIN category c USING (category_id)
WHERE c.name = 'Horror'
GROUP BY a.actor_id, a.last_name, a.first_name
HAVING COUNT(*) >= 4
ORDER BY num_appearance DESC;

-- 5
SELECT c.name, COUNT(*) as num_pg_films
FROM category c
    JOIN film_category fc USING (category_id)
    JOIN film f USING (film_id)
WHERE f.rating = 'PG'
GROUP BY c.name
HAVING COUNT(*) = (
    SELECT MAX(pg_count)
    FROM (
        SELECT COUNT(*) as pg_count
        FROM category c2
            JOIN film_category fc2 USING (category_id)
            JOIN film f2 USING (film_id)
        WHERE f2.rating = 'PG'
        GROUP BY c2.category_id
    ) as counts
);

-- 6
SELECT f.title, COUNT(*) as num_rentals
FROM film f
    JOIN inventory i USING (film_id)
    JOIN rental r USING (inventory_id)
WHERE f.rating = 'PG'
GROUP BY f.title
HAVING COUNT(*) > (
    SELECT AVG(rental_count)
    FROM (
        SELECT COUNT(*) as rental_count
        FROM film f2
            JOIN inventory i2 ON f2.film_id = i2.film_id
            JOIN rental r2 ON i2.inventory_id = r2.inventory_id
        WHERE f2.rating = 'PG'
        GROUP BY f2.film_id
    ) as pg_rentals
)
ORDER BY num_rentals DESC;

SELECT a.actor_id, a.first_name, a.last_name
FROM actor a
WHERE NOT EXISTS

SELECT pt_id AS stock_id, c_name, loc_id
FROM part
WHERE quantity > 0
UNION
SELECT pr_id AS stock_id, c_name, loc_id
FROM product

SELECT p.pt_id, p.batch_id, p.quantity
FROM part p
EXCEPT
SELECT p2.pt_id, p2.batch_id, p2.quantity
FROM part p2, part p3
WHERE p3.quantity > p2.quantity