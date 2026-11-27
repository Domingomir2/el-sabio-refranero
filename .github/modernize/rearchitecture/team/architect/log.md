# Architect Log

## [t2] Analyzed browser runtime and API/data boundaries
- Angular 22 routes and components are the browser runtime units; Spring Boot/PostgreSQL are external to browser reachability.
- The V2 migration actually contains 180 unique proverb records, 540 option rows, and 90 records per series; it must be verified/exported completely for implementation.
- Proverb ID 41 contains the source typo `A donde va the gente.` in the main row while the option row uses `A donde va la gente.`; preserve or intentionally correct explicitly.
- Existing player-count state is a matched in-memory cross-unit flow.
- Learnings consumed: [architect/browser-runtime-seam]

## [t2.1] Documented target mitigations for current HIGH dependency findings
- Browser-only mitigation is an Observable-compatible local service boundary: local dice, challenge, sampling, and answer validation with no port 8080 calls.
- Data mitigation requires a complete checked-in browser fixture; direct parsing found 180 seed rows and 540 option rows, so t2's 160-row wording is stale/incomplete.
- Backend sources remain frozen legacy residue; implementation scope stays in frontend services/models/features.
- Learnings consumed: [architect/browser-runtime-seam]

## [t2.2] Reconciled HIGH findings into verifiable target constraints
- External-API removal is measurable by zero active port-8080/HttpClient/ApiService runtime references and Java-independent browser smoke execution.
- Seed preservation is measured as 180 unique IDs, 540 options, exactly three options per record, and 90 records per series.
- ID 41 is a documented source inconsistency: the main row says `A donde va the gente.` while the option says `A donde va la gente.`; target tests must make the chosen policy explicit.
- Learnings consumed: [architect/browser-runtime-seam]
