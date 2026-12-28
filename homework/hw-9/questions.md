# HW-9: Subqueries

**Setup:** use the film rental database from class (the Sakila/Pagila sample data). These are the tables and columns you need:

```
film(film_id, title, length, rating, replacement_cost)
category(category_id, name)
film_category(film_id, category_id)
actor(actor_id, first_name, last_name)
film_actor(actor_id, film_id)
store(store_id)
inventory(inventory_id, film_id, store_id)
rental(rental_id, inventory_id)
```

**Rule:** don't use `LIMIT`. Include all ties.

## Questions

1. Find the films that have the longest length of any film **and** a replacement cost above the average for all films. Return the film id, title, length, and replacement cost.
2. Find the longest PG-13 film or films. Return the film id, title, and length.
3. Find all G-rated "Action" films that have been rented at least 15 times. Return the film id, title, and number of rentals, sorted by number of rentals (highest first), then title.
4. Find all actors who have been in at least 4 "Horror" films. Return the number of horror films, actor id, last name, and first name, sorted by number of films (highest first).
5. Find the category or categories with the most PG-rated films. Return the category name and number of PG films.
6. Find all PG-rated films that have been rented more times than the average PG-rated film. For the average, count only PG films that have been rented at least once. Return the title and number of rentals, sorted by number of rentals (highest first).
7. Using `NOT EXISTS`, find all actors who have never been in a PG-rated film. Return the actor id, first name, and last name.
8. Find all films that **every** store has in its inventory. Return the film id and title. Your query should still work if more stores are added.

## Extra practice: set operations

These come from two unnumbered queries at the end of `hw9.sql`. There is no data for them in this repo.

```
part(pt_id, batch_id, quantity, c_name, loc_id)
product(pr_id, c_name, loc_id)
```

9. List everything in stock: all parts with a quantity above 0, and all products. Return one combined list with the part or product id (as `stock_id`), `c_name`, and `loc_id`.
10. Without using aggregate functions, find the part or parts with the highest quantity. Return the part id, batch id, and quantity.

## Check your answers

<details>
<summary>Expected results (from the Homework 9 write-up)</summary>

| Question | Expected |
|---|---|
| 1 | 6 films, all 185 minutes long |
| 2 | CHICAGO NORTH, GANGS PRIDE, POND SEATTLE |
| 3 | 12 films. First is PRIMARY GLASS with 27 rentals |
| 4 | 16 actors. First is JULIA MCQUEEN with 7 films |
| 5 | Family, with 18 films |
| 6 | First is BUCKET BROTHERHOOD with 34 rentals |
| 7 | 1 actor: SALMA NOLTE (id 122) |
| 8 | Starts with film ids 1, 4, 6, 7, 9, 10 when sorted by id |

</details>
