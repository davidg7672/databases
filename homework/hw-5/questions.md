# HW-5: Dynamic SQL

Write a command-line program that lets a user view and change the `country` and `border` tables.

**Setup:** run `hw5.sql`, then fill in `config.py` with your database login (see `python/example_config.py`). The `python/sql_test_*.py` files are examples of running SQL from Python.

**Rules:**

- Pass user input as query parameters (`%s`). Never build SQL by joining strings together.
- Commit after every change to the database.
- Treat a border as the same border in either direction: US-CA is CA-US.

## Questions

Show this menu repeatedly until the user exits. Print an error and show the menu again if the choice isn't a number from 1 to 7.

```
1. List countries
2. Add country
3. Add border
4. Find countries based on gdp and inflation
5. Update country's gdp and inflation
6. Remove border
7. Exit
```

1. **List countries.** Print every country in this format:
   `Mexico (MX), per capita gdp $12600, inflation rate 4.2%`
2. **Add country.** Ask for a code, name, GDP, and inflation, then insert the country. If the code is already in use, print a message and change nothing.
3. **Add border.** Ask for two country codes and a border length, then insert the border. Print a message and change nothing if the border already exists in either direction, or if either country doesn't exist.
4. **Find countries.** Ask for a minimum and maximum GDP and a minimum and maximum inflation. Print all countries within both ranges, including the endpoints, sorted by GDP (highest first), then inflation (lowest first). Print a message if there are none.
5. **Update country.** Ask for a country code, a new GDP, and a new inflation, then update that country. If it doesn't exist, print a message.
6. **Remove border.** Ask for two country codes and delete the border between them, whichever direction it is stored in. If it doesn't exist, print a message.
7. **Exit.** Close the database connection and end the program.

## Check your answers

Start from a fresh run of `hw5.sql` and do these in order.

| Try | Expected |
|---|---|
| Add country `TR`, Turkiye, 7000, 4.9 | Added |
| Add country `MX` | Already exists |
| Find GDP 0 to 99999, inflation 4.0 to 5.0 | Brazil, Mexico, Turkiye (in that order) |
| Find GDP 10000 to 20000, inflation 1.0 to 2.0 | None found |
| Add border `BR`, `CA`, 3000 | Added |
| Add border `CA`, `US`, 8893 | Already exists (stored as US-CA) |
| Add border `US`, `ZZ`, 100 | Country doesn't exist |
| Update `ML` | Country doesn't exist |
| Remove border `CA`, `BR` | Removed (stored as BR-CA) |
| Remove border `MX`, `TH` | Border doesn't exist |
