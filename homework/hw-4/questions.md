# HW-4: Views and Set Operations

**Setup:** run `../hw-3/hw3_1.sql` to create the `country`, `province`, `city`, and `border` tables.

```
country(country_code, country_name, gdp, inflation)
province(province_name, country_code, area)
city(city_name, province_name, country_code, population)
border(country_code_1, country_code_2, border_length)
```

**Rule:** don't use aggregate functions (`COUNT`, `MAX`, ...) or `GROUP BY`.

## Questions

1. Create a view called `country_city` that lists every city along with its country. Include the country code, country name, city name, and city population.
2. Using `country_city`, find all countries that have at least two different cities with populations over 1,500,000. Return the country code, country name, GDP, and inflation, with one row per country. Sort by GDP (highest first), then inflation (lowest first).
3. The `border` table stores each border in only one direction. Create a view called `border_full` that contains every border in **both** directions, with its length.
4. Using `border_full`, find all countries with a GDP over 15,000 and inflation under 2.5 that border a country with a GDP of at most 15,000 and inflation of at least 2.5. Return the country code and name, with one row per country.
5. Using a set operation, find the country or countries with the highest inflation. Return the country code, country name, and inflation. Include all ties.

## Check your answers

<details>
<summary>Expected results</summary>

| Question | Expected |
|---|---|
| 1 | 84 rows in the view |
| 2 | US, CA, BR (in that order) |
| 3 | 4 rows in the view |
| 4 | US |
| 5 | BR and MX, both 4.2 |

</details>
