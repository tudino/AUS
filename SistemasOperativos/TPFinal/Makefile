TAG_API=latest # Default version
TAG_APACHE=latest # Default version

build: build-api build-apache

build-apache: # Build biblioteca-apache image with tag
	docker build . -f Dockerfile.apache -t biblioteca-apache:$(TAG_APACHE)

build-api: # Build biblioteca-fastapi image with tag
	docker build . -f Dockerfile.api -t biblioteca-fastapi:$(TAG_API)

up: # Docker compose up detached build included
	docker compose up -d --build

down: # Docker compose down
	docker compose down

downv: # Docker compose down and remove volumes
	docker compose down -v

restart: # Docker compose restart
	docker compose restart