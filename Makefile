up-prod:
	docker compose -f docker-compose.yml pull && \
	docker compose up

up-dev:
	docker compose -f docker-compose.yml -f docker-compose.dev.yml build && \
	docker compose up

nuke-docker:
	docker system prune -a --volumes -f # deletes all docker images, containers and volumes

nuke-docker-gentle:
	docker system prune -a -f # same BUT without volumes