# psql Cheat Sheet (PostgreSQL)

Commands that start with `\` are psql commands. They don't need a `;` at the end.
SQL statements (`SELECT`, `CREATE`, ...) **do** need a `;`.

## Connect

| Command | What it does |
|---|---|
| `psql postgres` | Open psql, connected to the `postgres` database |
| `psql -d mydb` | Connect to the database `mydb` |
| `psql -U username -d mydb` | Connect as a specific user |
| `psql -h localhost -p 5432 -U username -d mydb` | Connect with host and port spelled out |
| `\c mydb` | Switch to another database from inside psql |
| `\conninfo` | Show which database and user you're connected as |
| `\q` | Quit psql |

## Look around

| Command | What it does |
|---|---|
| `\l` | List all databases |
| `\dt` | **List tables** in the current database |
| `\dt+` | List tables with size and description |
| `\dt *.*` | List tables in every schema |
| `\d tablename` | Show a table's columns, types, keys and indexes |
| `\d+ tablename` | Same, with more detail |
| `\d` | List tables, views and sequences |
| `\dv` | List views |
| `\di` | List indexes |
| `\ds` | List sequences |
| `\dn` | List schemas |
| `\df` | List functions |
| `\du` | List users and roles |

The same "what tables exist" check in plain SQL:

```sql
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public';
```

## Databases

```sql
CREATE DATABASE mydb;
DROP DATABASE mydb;          -- you can't drop the one you're connected to
```

## Tables

```sql
CREATE TABLE pets (
    id      SERIAL PRIMARY KEY,
    name    VARCHAR(50) NOT NULL,
    species VARCHAR(30),
    age     INT CHECK (age >= 0),
    owner_id INT REFERENCES owners(id)
);

ALTER TABLE pets ADD COLUMN weight NUMERIC(5,2);
ALTER TABLE pets DROP COLUMN weight;
ALTER TABLE pets RENAME COLUMN name TO pet_name;
ALTER TABLE pets RENAME TO animals;

DROP TABLE pets;
DROP TABLE IF EXISTS pets CASCADE;   -- also drops things that depend on it
TRUNCATE pets;                       -- delete all rows, keep the table
```

## Rows

```sql
INSERT INTO pets (name, species, age) VALUES ('Rex', 'dog', 3);
INSERT INTO pets (name, species, age) VALUES ('Tom', 'cat', 2), ('Bo', 'dog', 5);

SELECT * FROM pets;
SELECT name, age FROM pets WHERE species = 'dog' ORDER BY age DESC LIMIT 5;

UPDATE pets SET age = 4 WHERE name = 'Rex';
DELETE FROM pets WHERE age > 10;     -- without WHERE, this deletes every row
```

## Queries you'll use a lot

```sql
-- Count and group
SELECT species, COUNT(*) AS total
FROM pets
GROUP BY species
HAVING COUNT(*) > 1;

-- Join
SELECT p.name, o.name AS owner
FROM pets p
JOIN owners o ON p.owner_id = o.id;

-- Left join (keep pets with no owner)
SELECT p.name, o.name AS owner
FROM pets p
LEFT JOIN owners o ON p.owner_id = o.id;

-- Pattern match (ILIKE ignores case)
SELECT * FROM pets WHERE name ILIKE 'r%';

-- Subquery
SELECT * FROM pets WHERE age > (SELECT AVG(age) FROM pets);
```

## Run files and save output

| Command | What it does |
|---|---|
| `\i path/to/file.sql` | Run a .sql file from inside psql |
| `psql -d mydb -f file.sql` | Run a .sql file from the terminal |
| `\o output.txt` | Send query results to a file (`\o` alone switches back) |
| `\copy pets TO 'pets.csv' CSV HEADER` | Export a table to CSV |
| `\copy pets FROM 'pets.csv' CSV HEADER` | Import a CSV into a table |

## Handy psql settings

| Command | What it does |
|---|---|
| `\x` | Toggle vertical display (good for wide rows) |
| `\timing` | Show how long each query takes |
| `\e` | Edit the last query in your text editor |
| `\s` | Show command history |
| `\?` | Help for all `\` commands |
| `\h CREATE TABLE` | Help for an SQL command |

## Fixing common problems

- **Prompt shows `mydb-#` instead of `mydb=#`:** you started a statement and haven't
  finished it. Type `;` and press Enter, or press `Ctrl+C` to cancel.
- **Long output shows `(END)` or `:`:** you're in the pager. Press `q` to get out.
- **`relation "x" does not exist`:** check the table name with `\dt`, and check you're
  in the right database with `\conninfo`.
- **A transaction failed and every command now errors:** run `ROLLBACK;`.
