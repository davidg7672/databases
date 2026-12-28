# HW-10: Outer Joins, CASE, Window Functions, and CTEs

`README.md` in this folder explains the answers to Part B, so avoid it until you're done.

## Part A: Film rentals

**Setup:** use the film rental database from class (the Sakila/Pagila sample data). These are the tables and columns you need:

```
film(film_id, title, length, rating)
category(category_id, name)
film_category(film_id, category_id, last_update)
actor(actor_id, first_name, last_name)
film_actor(actor_id, film_id, last_update)
inventory(inventory_id, film_id, store_id, last_update)
```

1. Using an **outer join**, and no subqueries with `NOT IN` or `NOT EXISTS`, find all actors who have never been in a PG-rated film. Return the actor id, first name, and last name.
   *Watch out: an actor who has been in both PG and non-PG films should not be in your result.*
2. Label each film by its length: `feature` if it is at least 80 minutes, `short` if it is at most 50 minutes, and `featurette` otherwise. Return the film id, title, rating, length, and label (as `type`).
3. Number the films within each rating from shortest to longest, starting at 1 for each rating. Return the film id, title, rating, length, and number (as `rank`).
4. Using a **CTE**, list all the updates made to "Action" films. An update is a `last_update` value for the film in `film_actor` (type `actor`), `film_category` (type `category`), or `inventory` (type `inventory`). Return the film title, film id, update type, and update date, without duplicates. Sort by title, then update date.

## Part B: Recursive CTEs

### 5. Family tree

Find all ancestors of Zia Simpson and Bart Simpson Jr.: parents, grandparents, and so on. For each one, return:

- the ancestor
- the descendant (Zia or Bart Jr.)
- the distance, where a parent is 1 and a grandparent is 2
- the path, such as `Homer Simpson <- Lisa Simpson <- Zia Simpson`

Sort by descendant, then distance, then ancestor.

```sql
DROP TABLE IF EXISTS parent_child;

CREATE TABLE parent_child (
    parent_name VARCHAR(40) NOT NULL,
    child_name VARCHAR(40) NOT NULL
);

INSERT INTO parent_child (parent_name, child_name) VALUES
('Abraham Simpson', 'Homer Simpson'),
('Monica Simpson', 'Homer Simpson'),
('Homer Simpson', 'Bart Simpson'),
('Homer Simpson', 'Lisa Simpson'),
('Homer Simpson', 'Maggie Simpson'),
('Marge Simpson', 'Bart Simpson'),
('Marge Simpson', 'Lisa Simpson'),
('Marge Simpson', 'Maggie Simpson'),
('Bart Simpson', 'Bart Simpson Jr.'),
('Lisa Simpson', 'Zia Simpson');
```

### 6. Shortest flight routes

Each row below is a one-way flight and its distance. For every pair of cities where you can get from the first to the second, with any number of stops, find the shortest route. Return the start city, end city, total distance, and path, such as `Seattle -> Denver -> Dallas`. If several routes tie for shortest, return all of them. Sort by start city, end city, then path.

There are no loops in this data, so you don't need to guard against infinite recursion.

```sql
DROP TABLE IF EXISTS flight;

CREATE TABLE flight (
    flight_start VARCHAR(40) NOT NULL,
    flight_end VARCHAR(40) NOT NULL,
    flight_dist INTEGER NOT NULL
);

INSERT INTO flight (flight_start, flight_end, flight_dist) VALUES
('Seattle', 'San Francisco', 800),
('Seattle', 'Denver', 1300),
('San Francisco', 'Dallas', 1700),
('San Francisco', 'Denver', 900),
('Denver', 'Dallas', 800),
('Denver', 'Chicago', 1000),
('Dallas', 'Chicago', 900),
('Dallas', 'New York', 1500),
('Chicago', 'New York', 800),
('Seattle', 'Portland', 150),
('Portland', 'San Francisco', 650),
('Denver', 'Kansas City', 600),
('Kansas City', 'Chicago', 500),
('Dallas', 'Atlanta', 700),
('Atlanta', 'New York', 850);
```

## Check your answers

<details>
<summary>Expected results</summary>

| Question | Expected |
|---|---|
| 1 | 1 actor: SALMA NOLTE (id 122), the same answer as HW-9 question 7 |
| 5 | 10 rows: 5 ancestors for each person, up to distance 3 |
| 6 | 38 rows covering 33 pairs of cities. Seattle to New York is 3100 through Denver and Chicago. Seattle to San Francisco is an 800 tie: direct, or through Portland |

</details>
