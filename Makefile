# Defaults match the connection settings used by the project scripts.
PSQL ?= psql
DB_USER ?= kshitijs2004
DB_NAME ?= worldcup

.PHONY: help check queries import

help:
	@echo "Targets: check, queries, import"
	@echo "Override DB_USER/DB_NAME or PSQL if your PostgreSQL setup differs."

check:
	$(PSQL) --username=$(DB_USER) --dbname=$(DB_NAME) -v ON_ERROR_STOP=1 -f verify.sql

queries:
	bash queries.sh

import:
	@test -f games.csv || (echo "games.csv is required in the repository root" >&2; exit 1)
	bash insert_data.sh
