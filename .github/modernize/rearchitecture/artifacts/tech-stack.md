# Tech Stack

## Frontend
- Angular 22.0.0 application framework; Angular CLI/build 22.0.5.
- TypeScript 6.0.2.
- RxJS 7.8.0.
- Vitest 4.0.8 and jsdom 28.0.0 for Angular tests.
- Browser package scripts: `start`, `build`, `watch`, `test`.

## Backend
- Java 21 target.
- Spring Boot 4.1.1.
- Spring WebMVC, Spring Data JPA, Spring Security, Spring Validation.
- Flyway/PostgreSQL and springdoc OpenAPI 3.1.0.
- PostgreSQL JDBC runtime.

## Database and deployment
- PostgreSQL 15 in Docker Compose.
- Flyway migrations V1–V7.
- Frontend and backend are separate local processes; frontend calls port 8080 and CORS allows port 4200 only.

## Runtime blocker
The browser's data and action features cannot run independently while `ApiService` and `GameService` use HTTP calls to `localhost:8080/api`.
