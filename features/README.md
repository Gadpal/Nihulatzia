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

## Tags

| Tag | Meaning |
|---|---|
| `@F-xx` | Scope item from the Vision & Scope document |
| `@REQ-xxx` | Requirement from the SRS |
| `@smoke` | Runs on every build |
| `@regression` | Full regression suite |
| `@manual` | Not automated yet |
| `@device` | Must run on the physical reference device |
