# World Cup Database

A PostgreSQL database project for recording FIFA World Cup match data and team information for the 2014 and 2018 tournaments.

This repository contains a database dump, a Bash script that imports match data from a CSV file, and a Bash script that runs a set of example SQL queries.

## Repository contents

- `worldcup.sql` — PostgreSQL dump that creates the `worldcup` database and the `teams` and `games` tables, including constraints and sample tournament data.
- `insert_data.sh` — Bash script that truncates the tables and loads match records into the database from `games.csv`.
- `queries.sh` — Bash script containing SQL queries for goals, tournament winners, rounds, and team names.
- `LICENSE` — MIT License.

## Database schema

### `teams`

- `team_id` — primary key; automatically generated.
- `name` — unique team name.

### `games`

- `game_id` — primary key; automatically generated.
- `year` — tournament year.
- `round` — match round.
- `winner_id` — foreign key referencing `teams.team_id`.
- `opponent_id` — foreign key referencing `teams.team_id`.
- `winner_goals` — goals scored by the winning team.
- `opponent_goals` — goals scored by the opposing team.

## Prerequisites

- PostgreSQL
- Bash
- A PostgreSQL role named `freecodecamp` for the default database workflow
- A `games.csv` file with columns:

```text
year,round,winner,opponent,winner_goals,opponent_goals
```

## Setup

1. Restore the database dump:

```bash
psql --username=freecodecamp --dbname=postgres -f worldcup.sql
```

2. Make sure `games.csv` is in the repository directory, then insert the data:

```bash
bash insert_data.sh
```

The script selects the `worldcup` database by default. If `test` is passed, it uses `worldcuptest` with the `postgres` username:

```bash
bash insert_data.sh test
```

## Run example queries

```bash
bash queries.sh
```

The query script reports statistics such as total goals, average goals, the 2018 champion, teams that played in a selected round, champions by year, and teams whose names begin with a specific prefix.

## License

This project is licensed under the MIT License. See [LICENSE](LICENSE) for details.
