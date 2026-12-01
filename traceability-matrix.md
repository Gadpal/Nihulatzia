# Traceability Matrix

Links every scope item to its requirements, design, code, and tests, following the V-Model.
Filled in progressively: requirements in Phase 2, design in Phase 3, code in Phase 4, tests in Phase 5.

| Scope ID | Feature | Requirement IDs | Gherkin scenarios | Design ref | Code ref | Test cases | Result | Bugs |
|---|---|---|---|---|---|---|---|---|
| F-01 | Single default project | REQ-001 – REQ-004 | F-01_first_launch (5) | | | | | |
| F-02 | Tasks: create, rename, delete | REQ-010 – REQ-019 | F-02_tasks (12) | | | | | |
| F-03 | Sub-tasks: create, rename, delete | REQ-030 – REQ-034 | F-03_subtasks (8) | | | | | |
| F-04 | Statuses | REQ-040 – REQ-044 | F-04_statuses (4) | | | | | |
| F-05 | Status propagation rules | REQ-050, REQ-051 (ST-01 – ST-10) | F-05_status_propagation (10) | | | | | |
| F-06 | Manual ordering (drag and drop) | REQ-060 – REQ-065 | F-06_manual_ordering (8) | | | | | |
| F-07 | Recurring tasks | REQ-070 – REQ-079 | F-07_recurring_tasks (10) | | | | | |
| F-08 | Archive with auto-purge | REQ-080 – REQ-087 | F-08_archive (7) | | | | | |
| F-09 | Automatic backup | REQ-090, REQ-091 | F-09_backup (1) | | | | | |

## Coverage summary

| Metric | Value |
|---|---|
| MVP scope items | 9 |
| Items with requirements | 9 (100%) |
| Requirements with Gherkin scenarios | 47 of 47 testable functional requirements (100%) |
| Gherkin scenarios | 68 in 10 feature files |
| Tests passed | 0 |

Cross-cutting requirements (not tied to one scope item): REQ-100 – REQ-102, NFR-01 – NFR-09.
Covered by `GEN_general_ui` (3 scenarios): REQ-101, REQ-102, NFR-03.

Verified by inspection (checklist in the Phase 5 test plan, not Gherkin): REQ-044, REQ-064 (also has a scenario), REQ-090, REQ-100, NFR-04, NFR-05, NFR-06, NFR-08.
Verified by measured tests in the Phase 5 test plan: NFR-01, NFR-02, NFR-07, NFR-09.
