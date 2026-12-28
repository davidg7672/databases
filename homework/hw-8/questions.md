# HW-8: Aggregates, GROUP BY, and HAVING

## Part 1: World Factbook

**Setup:** run `../hw-3/hw3_1.sql`.

```
country(country_code, country_name, gdp, inflation)
province(province_name, country_code, area)
city(city_name, province_name, country_code, population)
```

1. Find the average and total population of all cities that are in a province with an area over 60,000, in a country with inflation of at most 1.8. Round the average to 2 decimal places.
2. Find the total area of each country, based on its provinces. Return the country code and total area.
3. Find the total population of each country, based on its cities. Return the country code, country name, GDP, inflation, and total population.
4. Find the number of cities in each country. Return the country code, country name, and number of cities, sorted by number of cities (highest first).
5. For each country with a GDP over 15,000 and a total area of at least 400,000, find its total area and number of cities. Return the country code, GDP, total area, and number of cities, sorted by number of cities (highest first).
   *Watch out: compare your areas and city counts with your answers to (2) and (4). They should match.*

## Part 2: Film rentals

**Setup:** use the film rental database from class (the Sakila/Pagila sample data). These are the tables and columns you need:

```
film(film_id, title, length, rating, rental_rate, replacement_cost, special_features)
category(category_id, name)
film_category(film_id, category_id)
actor(actor_id, first_name, last_name)
film_actor(actor_id, film_id)
inventory(inventory_id, film_id, store_id)
rental(rental_id, inventory_id)
```

1. Find the total number of films, the shortest, longest, and average film length, and the number of different `special_features` values. Round the average to 2 decimal places.
2. For each rating, find the number of films and their average length, rounded to 2 decimal places. Sort by average length (highest first).
3. For each category, find the number of films, the minimum, maximum, and average rental rate, and the minimum, maximum, and average replacement cost. Round averages to 2 decimal places. Sort by category name.
4. For each rating, find how many times "Classics" films have been rented from store 1. Sort by number of rentals (highest first).
5. Find all PG-rated "Horror" films that have been rented at least 10 times. Return the title and number of rentals, sorted by number of rentals (highest first).
6. Find all actors who have been in at least 5 "Sports" films. Return the first name, last name, and number of sports films, sorted by number of films (highest first), then last name, then first name. *Two different actors can share a name.*

## Check your answers

<details>
<summary>Part 1 expected results</summary>

(1) Average 1258600.00, total 25172000

(2) to (4):

| Country | Total area | Total population | Cities |
|---|---|---|---|
| US | 2067170 | 25172000 | 20 |
| BR | 1443176 | 33940000 | 16 |
| CA | 4225034 | 12325000 | 16 |
| MX | 199817 | 13068000 | 16 |
| TH | 26788 | 13716000 | 16 |

(5) US, BR, and CA, with the same areas and city counts as above

</details>

<details>
<summary>Part 2 expected results (from the Homework 8 write-up)</summary>

| Question | Expected |
|---|---|
| 1 | 1000 films, lengths 46 to 185, average 115.27, 15 special features values |
| 2 | 5 rows. First is PG-13 (223 films, 120.44), last is G (178 films, 111.05) |
| 3 | 16 rows. The film counts should add up to 1000 |
| 4 | R 126, PG 87, G 81, PG-13 79, NC-17 74 |
| 5 | First is LOLA AGENT with 24 rentals |
| 6 | First is BEN WILLIS with 9 films |

</details>
