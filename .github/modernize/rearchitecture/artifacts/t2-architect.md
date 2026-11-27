# t2 — Current-State Architecture Analysis

## Summary
The application is a full-stack Angular 22 + Spring Boot 4.1.1 + PostgreSQL project. The browser UI is organized around a mobile-first shell and four functional surfaces: home, 47-square board game, 3x3 proverb bingo, and riddles. Runtime behavior currently depends on `http://localhost:8080/api` and seeded PostgreSQL data. The mobile-wrapper directory is empty.

## Deliverables
- [architecture_index.md](./architecture_index.md) — implementation navigation and consumption guide
- [project-structure.md](./project-structure.md) — modules, layers, entry points
- [tech-stack.md](./tech-stack.md) — existing framework and dependency inventory
- [data-model.md](./data-model.md) — existing entity and schema inventory
- [unit_graph.yaml](./unit_graph.yaml) — external units and shared references
- [migration_boundary.yaml](./migration_boundary.yaml) — minimum browser-runtime rewrite boundary
- [wire_contracts.yaml](./wire_contracts.yaml) — existing API and data contracts
- [shared_modules.yaml](./shared_modules.yaml) — shared client/server modules
- [cross_unit_state.yaml](./cross_unit_state.yaml) — shared state flows
- [seams.yaml](./seams.yaml) — browser/API migration seam
- `units/*/{behavior,bindings,unit_decomposition}.yaml` — per-unit contracts

## Upstream Artifacts Consumed
- `.github/modernize/rearchitecture/board.md` — task state and repository scope
- `.github/modernize/rearchitecture/artifacts/project-profile.yaml` — baseline repository grouping
- `none — no context.md, decisions.md, or architect inbox existed at task start`

## Evidence Mapping
- `frontend/src/app/app.routes.ts` route declarations -> `unit_graph.yaml`
- `frontend/src/app/core/services/*.ts` HTTP dependencies -> `wire_contracts.yaml`
- `backend/src/main/java/.../controller/*.java` REST endpoints -> `wire_contracts.yaml`
- `backend/src/main/resources/db/migration/*.sql` and `schema.sql` -> `data-model.md`

## Findings
- **HIGH:** Browser features fail without the Java API: dice roll, random challenges, random cards, and answer validation all use hard-coded `http://localhost:8080/api`.
- **HIGH:** The existing seed migration contains 180 unique numbered proverb rows (90 `SERIE_1` and 90 `SERIE_2`) and 540 option rows; browser replacement must preserve the complete dataset rather than the earlier 160-row estimate.
- **MEDIUM:** One source migration value is inconsistent with the option table: proverb 41 has `A donde va the gente.` while its option row is `A donde va la gente.`; preserve source parity or document and test an intentional correction.
- **MEDIUM:** Bingo and riddles depend on random sampling plus client-side game state; no server persistence is required for the core requested browser runtime.
- **MEDIUM:** CORS and Spring Security permit only `http://localhost:4200`, which is an Angular-development coupling that target browser hosting must remove.
- **LOW:** The mobile-wrapper directory has no files, so it does not impose an additional runtime contract.

## Test Results
- No build or runtime test was run for this read-only analysis task.
- Repository evidence was inspected with file views and line searches.
