SHELL := /bin/bash
MODEL ?= qwen2.5-coder:3b

.PHONY: docker-up docker-down docker-build logs api-logs claude-run api-restart

## Start all services
docker-run:
	docker compose up -d
	@echo "Waiting for Ollama to be ready..."

## Stop all services and remove volumes
docker-down:
	docker compose down -v

## Rebuild all images from scratch
docker-build:
	docker compose build --no-cache

## Shell into Claude Code and launch it
claude-run:
	docker compose exec claude bash -lc "claude --model $(MODEL)"

## Tail logs for all services
logs:
	docker compose logs -f

## Tail API logs only
api-logs:
	docker compose logs -f api

## Restart just the API (e.g. after config changes)
api-restart:
	docker compose restart api