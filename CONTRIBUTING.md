# Contributing

Contributions are welcome. Please keep changes focused and describe the purpose of a pull request clearly.

## Before submitting

- Restore `worldcup.sql` against PostgreSQL to verify the schema.
- Run `insert_data.sh test` against a test database named `worldcuptest`.
- Run `queries.sh` when changing shell queries.
- Keep CSV columns and team names consistent with `teams` data.
