SHELL := /bin/sh

.PHONY: up down logs iex reset-db seed test

up:
	docker compose up -d --build

down:
	docker compose down -v

logs:
	docker compose logs -f web

iex:
	docker compose exec web /app/bin/work_os remote

reset-db:
	docker compose exec db psql -U postgres -c 'DROP DATABASE IF EXISTS work_os_dev;'
	docker compose exec db psql -U postgres -c 'CREATE DATABASE work_os_dev;'
	docker compose run --rm migrations

seed:
	docker compose exec web /app/bin/work_os eval 'Elixir.WorkOS.Release.migrate()'
	docker compose exec web /app/bin/work_os eval 'Elixir.Code.eval_file("priv/repo/seeds.exs")'

test:
	mix test

