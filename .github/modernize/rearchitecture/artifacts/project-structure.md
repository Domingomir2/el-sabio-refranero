# Project Structure

## Project type
Full-stack web application consisting of an Angular frontend and Spring Boot backend, with PostgreSQL schema/migrations and an empty mobile-wrapper directory.

## Frontend
- `frontend/src/main.ts`: Angular browser bootstrap.
- `frontend/src/app/app.config.ts`: router and HTTP provider.
- `frontend/src/app/app.routes.ts`: layout plus `/home`, `/sabio`, `/riddles`, `/bingo`.
- `frontend/src/app/features/`: route components for home, board game, riddles, and bingo.
- `frontend/src/app/core/services/`: HTTP and player/game state services.
- `frontend/src/app/core/models/`: shared TypeScript response and session models.
- `frontend/src/app/layout/`: mobile-first shell and player-count selector.

## Backend
- `backend/src/main/java/.../controller`: REST endpoints.
- `backend/src/main/java/.../service`: proverb/game/card/bingo logic.
- `backend/src/main/java/.../repository`: Spring Data JPA repositories.
- `backend/src/main/java/.../model`: JPA entities and DTO-adjacent types.
- `backend/src/main/resources/db/migration`: Flyway schema and seed migrations.
- `backend/src/test`: service and application tests.

## Data and runtime
- `schema.sql`: six-table logical schema.
- `docker-compose.yml`: PostgreSQL 15 container and persistent volume.
- `mobile-wrapper`: no files found.
