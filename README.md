# Feature Files

Gherkin scenarios, written in Phase 2 and executed in Phase 5.

## Conventions

- One `.feature` file per scope item, e.g. `F-05_status_propagation.feature`
- Every scenario is tagged with its scope and requirement IDs so it can be traced:

```gherkin
@F-05 @REQ-021 @smoke
Scenario: Completing the last sub-task completes the parent task
  Given a task "Buy groceries" with status "In progress"
  And it has sub-tasks "Milk" with status "Done" and "Bread" with status "To do"
  When I mark the sub-task "Bread" as "Done"
  Then the task "Buy groceries" has status "Done"
```

## UI text and test data

- Feature files are English only. UI text is referenced by its string-resource key, e.g. `"empty_state_start_here"` (DEC-50).
- Hebrew test values (titles) are referenced by ID and defined in [test-data.md](test-data.md).
- Dates use the device's local time. `Given today is "Sunday 2026-11-15" at "10:00"` sets the clock for the scenario.

## Files

| File | Scope | Scenarios |
|---|---|---|
| `F-01_first_launch.feature` | Default project, empty state | 5 |
| `F-02_tasks.feature` | Create, rename, delete, undo, titles | 12 |
| `F-03_subtasks.feature` | Sub-tasks | 8 |
| `F-04_statuses.feature` | Status cycle | 4 |
| `F-05_status_propagation.feature` | Rules ST-01 to ST-09 | 10 |
| `F-06_manual_ordering.feature` | Drag and drop | 8 |
| `F-07_recurring_tasks.feature` | Recurrence and reset | 10 |
| `F-08_archive.feature` | Archive, restore, purge | 7 |
| `F-09_backup.feature` | Auto Backup restore | 1 |
| `GEN_general_ui.feature` | Theme, orientation, data safety | 3 |

## Tags

| Tag | Meaning |
|---|---|
| `@F-xx` | Scope item from the Vision & Scope document |
| `@REQ-xxx` | Requirement from the SRS |
| `@smoke` | Runs on every build |
| `@regression` | Full regression suite |
| `@manual` | Not automated yet |
| `@device` | Must run on the physical reference device |
| `@ST-xx` | Status rule from SRS §4 |
| `@GEN`, `@NFR-xx` | Cross-cutting and non-functional requirements |
