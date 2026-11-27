# Browser Runtime Seam

The smallest browser runtime boundary should replace API-backed services while keeping the Angular routes and UI components.

## What Happened
The El Sabio Refranero frontend is Angular 22 and all active data/game HTTP calls are hard-coded to `localhost:8080/api`. The source seed migration provides sufficient proverb text and options for a browser-local fixture. This finding originated in t2.

## Takeaway
Keep the backend files as deferred legacy residue. Rewrite only the frontend HTTP services and subscribed components needed to expose local Observable-compatible data, while preserving route names and response shapes.

For the browser runtime, map existing HTTP-facing services to local RxJS-compatible operations rather than introducing a browser server proxy. Preserve `DiceRollResult`, `ProverbChallenge`, `Proverb[]`, and `ValidationResponse` shapes. Preserve the SQL seed as a complete normalized fixture: direct parsing found 180 proverb rows and 540 three-option rows in V2, so implementation must verify the complete set rather than assuming the earlier 160-row description.

## History
- 2026-11-27 (el-sabio-refranero/t2): initial
- 2026-11-27 (el-sabio-refranero/t2.1): added concrete HIGH-finding mitigations and corrected the seed count evidence from source parsing
- 2026-11-27 (el-sabio-refranero/t2): retry reconciliation confirmed 180 unique proverb IDs, 540 option rows, 90 rows per series, and the ID-41 source typo mismatch
- 2026-11-27 (el-sabio-refranero/t2.2): reconciled findings into pass/fail target constraints: zero active browser port-8080/HttpClient/ApiService dependency and fixture cardinality of 180 IDs plus 540 options
