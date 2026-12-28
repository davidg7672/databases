# HW-3: Joins

The original handout is [hw-3.pdf](hw-3.pdf). It says "small area" or "high inflation" and lets you pick the numbers; this version fixes them so you can check your answers.

**Setup:** run `hw3_1.sql`. For extra practice, first write the `CREATE TABLE` statements yourself from Part 1 of the handout.

```
country(country_code, country_name, gdp, inflation)
province(province_name, country_code, area)
city(city_name, province_name, country_code, population)
border(country_code_1, country_code_2, border_length)
```

A province is identified by its name **and** country. Each border is stored only once, in one direction.

**Rules:** use as few joins as possible, and use `DISTINCT` and `ORDER BY` only when needed.

## Questions

1. Using a **comma join**, find all provinces with an area of at most 50,000 in a country with inflation of at least 1.8. Return the country code, country name, inflation, province name, and area. Sort by inflation (highest first), then country code (A to Z), then area (smallest first).
2. Rewrite (1) using `JOIN` syntax.
3. Using **comma joins**, find all provinces that have at least one city with a population over 500,000. Return the country code, country name, province name, and area, with one row per province.
4. Rewrite (3) using `JOIN` syntax.
5. Using **comma joins**, find all provinces that have at least **two** cities with populations over 500,000. Return the same columns as (3), with one row per province. Don't use `GROUP BY`.
6. Rewrite (5) using `JOIN` syntax.
7. Using `JOIN` syntax, find all pairs of different cities with the same population. Cities are different if their name, province, or country differs. Return the city name, province name, and country code of each city, plus the population (7 columns). Return each pair only once: not both (A, B) and (B, A).
8. Using **comma joins**, find all countries with a GDP over 15,000 and inflation under 2.5 that border a country with a GDP of at most 15,000 and inflation of at least 2.5. Return the country code and name, with one row per country. Your query must work whichever way around the border is stored.
9. Rewrite (8) using `JOIN` syntax.
10. Find all cities with a population of at least 1,000,000 in a province with an area of at most 50,000, in a country with a GDP of at least 5,000. Return the country name, province name, city name, population, area, and GDP. Sort by GDP (highest first), then population (highest first), then area (smallest first).

## Check your answers

<details>
<summary>Expected results</summary>

| Question | Expected |
|---|---|
| 1, 2 | 7 rows: 1 in BR, 2 in MX, 4 in TH. First is Rio de Janeiro State, last is Chiang Mai |
| 3, 4 | 18 rows |
| 5, 6 | 13 rows |
| 7 | 7 rows |
| 8, 9 | 1 row: US |
| 10 | 6 rows. First is Rio de Janeiro, last is Chiang Mai |

For (8), also try swapping the stored border to `('MX', 'US', 3145)`. You should still get US.

</details>
