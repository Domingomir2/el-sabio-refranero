# t1 — Spanish Proverb App Feature Inventory and Preservation Criteria

## Scope Baseline

- **Discovery method:** Reviewed precomputed current-state research artifacts and unit behavior contracts for the existing Angular/Spring/PostgreSQL application.
- **Total functional domains discovered:** 5
- **Items in scope:** 5 domains (app shell, home, 47-square board game, riddles, and bingo).
- **Out of scope for this inventory:** Source-code implementation, backend modification, database migration execution, API redesign, and third-party deployment.
- **Browser rewrite objective:** Preserve observable proverb-app behavior while removing the required external Java backend.

## Assumptions

- The browser-runnable application should retain the existing Spanish language and visual product identity.
- “Preserve core existing behavior and data where practical” means preserving the existing user flows and the seeded proverb data when it can be bundled locally.
- The mobile-wrapper directory is not an active product surface because it contains no implementation.
- Local game state is sufficient for the core experience; server accounts, authentication, and shared persistence are not identified as existing user-facing requirements.

## Upstream Artifacts Consumed

- `.github/modernize/rearchitecture/board.md` — current phase and task dependencies.
- `.github/modernize/rearchitecture/artifacts/project-structure.md` — functional domains and runtime entry points.
- `.github/modernize/rearchitecture/artifacts/tech-stack.md` — existing frontend, backend, database, and API coupling.
- `.github/modernize/rearchitecture/artifacts/data-model.md` — existing proverb, card, and bingo entities and seed scale.
- `.github/modernize/rearchitecture/artifacts/t2-architect.md` — current-state findings and migration boundary.
- `.github/modernize/rearchitecture/artifacts/units/app-shell/behavior.yaml` — shell and player-count behavior.
- `.github/modernize/rearchitecture/artifacts/units/home/behavior.yaml` — home navigation behavior.
- `.github/modernize/rearchitecture/artifacts/units/sabio-board/behavior.yaml` — board game behavior.
- `.github/modernize/rearchitecture/artifacts/units/riddles/behavior.yaml` — riddle behavior.
- `.github/modernize/rearchitecture/artifacts/units/bingo/behavior.yaml` — bingo behavior.
- `.github/modernize/rearchitecture/artifacts/wire_contracts.yaml` — existing API semantics to preserve locally.
- `.github/modernize/rearchitecture/artifacts/cross_unit_state.yaml` — shared player-count state.

## Evidence Mapping

- `project-structure.md` -> app shell, home, board, riddles, and bingo domain inventory.
- `tech-stack.md` + `t2-architect.md` -> browser dependency removal and no-Java-runtime requirement.
- `data-model.md` -> preservation of proverb text, answers, options, cards, boards, and seed scale.
- `units/app-shell/behavior.yaml` -> 1–4 player selection and bottom navigation requirements.
- `units/home/behavior.yaml` -> destinations `/sabio`, `/riddles`, and `/bingo`.
- `units/sabio-board/behavior.yaml` -> 47-square board, dice, turn, challenge, and winner behavior.
- `units/riddles/behavior.yaml` -> trimmed-answer validation and 10-point scoring behavior.
- `units/bingo/behavior.yaml` -> 3x3 board, call history, duplicate-call avoidance, and line/bingo completion.
- `wire_contracts.yaml` -> same-shaped local challenge, dice, and random-proverb outcomes.
- `cross_unit_state.yaml` -> player count shared across shell and board.

## User Scenarios & Testing

### User Story 1 - Run the App in a Browser without Java (Priority: P1)

A visitor opens the application through the existing browser frontend and can use the game surfaces without starting, connecting to, or depending on a Java backend.

**Why this priority:** This is the rewrite objective and the minimum viable browser product.

**Independent Test:** Serve the browser app, stop or disconnect any Java/PostgreSQL runtime, and complete navigation plus at least one action in every primary surface.

**Acceptance Scenarios:**

1. **Given** no Java backend is running, **When** the browser app is served and opened, **Then** the app loads and shows its navigation shell.
2. **Given** the app is loaded locally, **When** a visitor opens Home, **Then** the Sabio board, Riddles, and Bingo destinations remain available.
3. **Given** no external database is available, **When** a visitor starts a game or loads a riddle set, **Then** the browser supplies bundled local data and completes the action.

### User Story 2 - Configure a 47-Square Sabio Board Game (Priority: P1)

A player selects a 1–4 player count, rolls the die, moves on the 47-square board, answers local proverb challenges on special squares, and wins by reaching square 47.

**Why this priority:** It is the primary game experience and contains the highest-risk behavior-preservation contracts.

**Independent Test:** Select a player count and play through movement, rejection, challenge, turn, and win outcomes.

**Acceptance Scenarios:**

1. **Given** the shell is open, **When** the player count is selected or changed to 1–4, **Then** the board initializes with the matching number of active players.
2. **Given** a player is at a position from which the result is at most 47, **When** a 1–6 roll is made, **Then** the player advances to the result and the active turn advances.
3. **Given** a player is 46 or less, **When** a roll would place the player above 47, **Then** the player remains at the previous square and the turn advances.
4. **Given** the player reaches square 47, **When** movement completes, **Then** a winner is declared and no normal movement continues.
5. **Given** movement reaches a special square, **When** no win has occurred, **Then** a random proverb challenge appears with answer choices.
6. **Given** a challenge fails, **When** processing completes, **Then** the active player returns to the previous square and the turn advances.
7. **Given** dice or challenge data cannot be processed, **When** the action fails, **Then** the Spanish message “Error al procesar la jugada.” is shown and rolling stops in a recoverable state.

### User Story 3 - Play Riddles and Earn Points (Priority: P1)

A player answers five-proverb riddle batches, receives points for correct answers, and advances through each batch.

**Why this priority:** Riddles are an independent visible game with clear preservation and scoring rules.

**Independent Test:** Start a batch, submit blank, wrong, and right answers, then verify advancement and score.

**Acceptance Scenarios:**

1. **Given** a riddle has loaded, **When** the answer field is blank or whitespace only, **Then** no correct-answer validation and no point increase occur.
2. **Given** a valid answer is submitted for the loaded riddle, **When** it matches the intended answer, **Then** the score increases by 10 points.
3. **Given** a valid answer is submitted, **When** it is wrong, **Then** the score does not increase.
4. **Given** another riddle remains in the batch, **When** progression occurs, **Then** the next riddle is displayed.
5. **Given** the batch is complete, **When** its end is reached, **Then** a new five-proverb batch is loaded.

### User Story 4 - Play 3x3 Bingo (Priority: P2)

A player generates a nine-cell proverb board, draws unique balls, marks matching cells, and observes line or full-board completion.

**Why this priority:** Bingo is a complete secondary flow with independently testable board and completion rules.

**Independent Test:** Generate a board, draw until a duplicate appears, mark cells, and verify line and bingo outcomes.

**Acceptance Scenarios:**

1. **Given** bingo starts, **When** the board is generated, **Then** it contains nine randomly selected local proverbs in a 3x3 layout.
2. **Given** the board is generated, **When** a draw occurs, **Then** one proverb is added to call history and new draws are unique from prior calls.
3. **Given** a proverb is called, **When** the matching cell is selected, **Then** the cell is marked.
4. **Given** a marked state is selected again, **When** toggling is allowed, **Then** the cell may be unmarked.
5. **Given** one complete row or column is marked and no line status is already shown, **When** completion is detected, **Then** line completion is shown.
6. **Given** all nine cells are marked, **When** completion is detected, **Then** bingo completion is shown and no further draw is allowed.

### User Story 5 - Navigate the Mobile-First Application Shell (Priority: P2)

A visitor moves among the home and game destinations through the existing shell and bottom navigation.

**Why this priority:** Navigation provides access to every core experience and preserves the existing interaction model.

**Independent Test:** Open each route and use bottom navigation to switch destinations.

**Acceptance Scenarios:**

1. **Given** the app shell is visible, **When** the visitor selects Home, Sabio, Riddles, or Bingo, **Then** the corresponding destination opens.
2. **Given** an invalid or unsupported player count is supplied, **When** it is below 1, **Then** the app coerces the value to 1.

## Edge Cases

- **Large or malformed local data:** Every game action must show a recoverable state rather than crash or leave loading indicators active.
- **Special-square challenge failure:** The board must remain on the previous position, advance the turn, and show “Error al procesar la jugada.”
- **No remaining unique bingo draws:** The app must avoid duplicate ball history and stop drawing if completion or local uniqueness prevents a valid draw.
- **Changing player count during play:** The app must reinitialize the board consistently and create the newly selected number of active players.
- **Whitespace riddle answers:** A blank or whitespace-only answer must not submit or award points.
- **Winning roll:** A roll that reaches exactly square 47 declares the winner and must not trigger an additional normal challenge.
- **Java unavailable:** Primary flows must work with the Java process stopped and without API/network calls.

## Functional Requirements

### Browser Runtime

- **REQ-001:** The application MUST run in a modern browser as a self-contained frontend experience.
- **REQ-002:** The application MUST support its primary product flows when no Java backend process is running.
- **REQ-003:** The application MUST NOT require PostgreSQL or another external database for the core browser experience.
- **REQ-004:** The application MUST preserve Spanish interface text and user-facing status messages where an existing equivalent exists.

### Navigation and Shared State

- **REQ-005:** The app MUST provide Home, Sabio board, Riddles, and Bingo destinations.
- **REQ-006:** The app MUST retain a mobile-first navigation shell and player-count selector.
- **REQ-007:** The app MUST allow 1–4 players and coerce a value below 1 to 1.
- **REQ-008:** A player-count change MUST be reflected by the active board state.

### 47-Square Board Game

- **REQ-009:** The board MUST represent 47 numbered squares.
- **REQ-010:** Dice results MUST be generated in the 1–6 range.
- **REQ-011:** A result of 47 or less MUST advance the active player and continue turn progression.
- **REQ-012:** An overshoot past 47 MUST reject movement and retain the previous position.
- **REQ-013:** The exact square 47 MUST declare a winner.
- **REQ-014:** Reaching a special square without winning MUST open a proverb challenge.
- **REQ-015:** A failed challenge MUST return the active player to the previous square and advance the turn.
- **REQ-016:** Processing failures MUST show “Error al procesar la jugada.” and leave a recoverable state.

### Riddles

- **REQ-017:** Riddle batches MUST contain five local proverb items.
- **REQ-018:** Blank or whitespace-only answers MUST not be validated or scored.
- **REQ-019:** A correct answer MUST add 10 points.
- **REQ-020:** A wrong answer MUST not add points.
- **REQ-021:** The riddle flow MUST advance to another proverb or load a new batch at the batch boundary.

### Bingo

- **REQ-022:** Bingo MUST generate a 3x3 board from nine local proverbs.
- **REQ-023:** Bingo draws MUST select from local proverbs and must not repeat a prior call.
- **REQ-024:** A user MUST be able to mark and unmark matching board cells.
- **REQ-025:** A completed row or column MUST report line completion once.
- **REQ-026:** A completed board MUST report bingo and prevent further draws.

### Core Data Preservation

- **REQ-027:** The browser data MUST preserve existing proverb text and answer/option relationships where practical.
- **REQ-028:** The browser data MUST preserve the 160-numbered-proverb seed scale or an explicitly defined practical local subset if a full fixture is not feasible.
- **REQ-029:** The browser data MUST preserve the option shape required to present three-answer proverb challenges.
- **REQ-030:** Card and bingo relationships MUST be representable locally even if only the visible 3x3 and 47-square flows use them.

### Quality and Run Instructions

- **REQ-031:** The browser application MUST include a documented local run command.
- **REQ-032:** The browser application MUST have a focused build or package validation that can run without Java.
- **REQ-033:** The browser application MUST have a server smoke check that confirms the app is reachable and usable.

## Key Entities

- **Proverb:** Numbered Spanish text, correct answer, series type, and associated answer options.
- **Proverb Option:** A distractor or correct option associated with a proverb.
- **Player:** Active game participant with position and turn state.
- **Card:** Numbered proverb collection grouped by card type and category.
- **Bingo Board:** Nine proverb cells plus line and full-board completion state.
- **Game Session:** Ephemeral browser state for current player, position, challenge, and turn progression.

## Success Criteria

### Measurable Outcomes

- **SC-001:** 100% of the 5 primary browser surfaces load and accept a basic interaction with the Java process unavailable.
- **SC-002:** The 47-square board passes movement, overshoot, challenge, failure, and exact-win acceptance checks.
- **SC-003:** Riddle score behavior awards exactly 10 points for a correct answer and 0 additional points for wrong or blank answers.
- **SC-004:** Bingo generates exactly 9 cells and 100% of successful draws are unique until bingo is completed.
- **SC-005:** The local app can be served and opened by the documented browser run command without PostgreSQL or Docker.
- **SC-006:** A focused build succeeds and a server smoke check returns a successful HTTP response.
- **SC-007:** All REQ-001 through REQ-033 requirements are either accounted for in implementation or explicitly deferred with downstream approval.

## Scope and Deferral

### In Scope

- Existing routes and user-facing surfaces.
- Local proverb challenges and random sampling.
- Local dice behavior.
- Player-count state.
- Riddle scoring and batch progression.
- Bingo board, call history, and win states.
- Browser-local, practical seed data.
- Documentation of browser run instructions and validation.

### Out of Scope

- Java source changes unless a downstream implementation finds an unavoidable blocker.
- External database setup for the core browser experience.
- Shared multi-device sessions or server-side user accounts.
- Administrative proverb CRUD.
- Mobile-wrapper implementation because no existing mobile code exists.
- Deployment-specific cloud infrastructure.

## Risks and Implementation Notes for Downstream Roles

- **HIGH:** The existing 160-proverb seed must not be silently lost; a local browser fixture or faithful subset is required.
- **MEDIUM:** Backend challenges include an intended correct answer and answer options; the browser target must preserve those semantic fields even though the server is removed.
- **MEDIUM:** An exact 47-square result may require special handling because overshoot is an existing rejection rule, not normal board wraparound.
- **LOW:** Bingo call history must avoid duplicate draws even when random sampling is repeated.

## Requirements Quality Checklist

- [x] Every requirement uses REQ-XXX format and has a unique ID.
- [x] Every functional requirement is independently verifiable.
- [x] User stories are prioritized P1/P2 and acceptance scenarios use Given-When-Then.
- [x] Scope, assumptions, edge cases, key entities, and success criteria are complete.
- [x] Existing behavior and data preservation are explicit.
- [x] The browser rewrite does not require a Java/PostgreSQL runtime for core flows.

## Test Results

- No production code or test suite was changed; this is a read-only PM inventory.
- Validation performed: cross-checked 5 unit behavior contracts, 1 shared-state contract, 1 wire-contract file, and 4 existing research summaries.
