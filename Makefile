COMPOSE=docker-compose -f

PRODUCTION=prod.docker-compose.yml
DEVELOPMENT=deployment/docker-compose.yml
SERVER=darts_master_manager_server

migration:
	docker exec -it $(SERVER) bash -c "cd ./worker/database && alembic revision --autogenerate -m "${message}""

build:
	bash ./scripts/build.sh
	$(COMPOSE) $(DEVELOPMENT) build --build-arg "ARTIFACT_PATH=./_build"

up-dev:
	$(COMPOSE) $(DEVELOPMENT) up -d

down-dev:
	$(COMPOSE) $(DEVELOPMENT) down --remove-orphans

logs-dev:
	$(COMPOSE) $(DEVELOPMENT) logs -f

.PHONY: build, up, down, logs, migration
