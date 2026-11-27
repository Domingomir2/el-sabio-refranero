# Architecture Index

## Implementation Guide

This index is not the full contract. Do not implement from this file alone; follow the artifact paths below.

### Global artifacts
- `unit_graph.yaml` — unit boundaries, trigger surfaces, dependencies, exported signatures, and shared refs.
- `migration_boundary.yaml` — implementation scope: `must_rewrite`, `copy_as_is`, `legacy_allowed_to_remain`, and `defer_cleanup`.
- `wire_contracts.yaml` — filter by `unit`; preserve all frozen/current external contracts.
- `shared_modules.yaml` — filter by `used_by_units`.
- `cross_unit_state.yaml` — filter flows where `writer.unit` or `reader.unit` equals the assigned unit.
- `seams.yaml` — filter cuts touching the unit; obey the frozen-side rule and bridge mapping.

### Unit: home
- external trigger: page route `/home`
- read: `units/home/behavior.yaml`, `units/home/bindings.yaml`, `units/home/unit_decomposition.yaml`
- evidence: navigation to `/sabio`, `/riddles`, and `/bingo` remains functional.

### Unit: sabio-board
- external trigger: page route `/sabio`
- read: `units/sabio-board/behavior.yaml`, `units/sabio-board/bindings.yaml`, `units/sabio-board/unit_decomposition.yaml`
- filter: `wire_contracts.yaml` rows unit `sabio-board`; shared module `proverb-data`; cross-unit player-count state.
- evidence: 48 squares, 1–4 player turns, dice movement, special-square challenge, win/reset behavior, and API-independent fallback.

### Unit: riddles
- external trigger: page route `/riddles`
- read: `units/riddles/behavior.yaml`, `units/riddles/bindings.yaml`, `units/riddles/unit_decomposition.yaml`
- filter: `wire_contracts.yaml` unit `riddles`; `shared_modules.yaml` module `proverb-data`.
- evidence: five-proverb batch, answer validation, score increments by 10, next/reload behavior.

### Unit: bingo
- external trigger: page route `/bingo`
- read: `units/bingo/behavior.yaml`, `units/bingo/bindings.yaml`, `units/bingo/unit_decomposition.yaml`
- filter: `wire_contracts.yaml` unit `bingo`; `shared_modules.yaml` module `proverb-data`.
- evidence: 3x3 board, random draw without duplicates, line/bingo detection, reset behavior.

### Unit: app-shell
- external trigger: application layout and navigation
- read: `units/app-shell/behavior.yaml`, `units/app-shell/bindings.yaml`, `units/app-shell/unit_decomposition.yaml`
- filter: cross-unit state `player-count`; relevant route bindings.
- evidence: bottom navigation, active route, 1–4 player selection, layout routing.
