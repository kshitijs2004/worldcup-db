# FCC World Cup Database

A PostgreSQL project that models FIFA World Cup match data for 2014 and 2018. It includes a database dump, a CSV data source, a data-import script, and a set of example SQL queries.

## Contents

- `worldcup.sql` — PostgreSQL schema and seed data
- `games.csv` — source match records used by the import script
- `insert_data.sh` — imports teams and games into PostgreSQL
- `queries.sh` — runs example analysis queries

## Requirements

- PostgreSQL 12 or newer
- `psql`
- Bash

## Setup

1. Create the database and restore the dump:

   ```bash
   psql -U postgres -f worldcup.sql
   ```

2. Import the CSV records:

   ```bash
   ./insert_data.sh
   ```

   The script normally uses:

   - database: `worldcup`
   - database user: `freecodecamp`

   For a test database named `worldcuptest`, run:

   ```bash
   ./insert_data.sh test
   ```

3. Run the example queries:

   ```bash
   ./queries.sh
   ```

Make the scripts executable if needed:

```bash
chmod +x insert_data.sh queries.sh
```

## Database Model

The database contains two tables:

- `teams` — team ID and team name
- `games` — tournament year, round, winner, opponent, and goal totals

Foreign keys in `games` connect both participating teams to the `teams` table.
