# Software Requirements Specification (SRS)

| | |
|---|---|
| **Product** | Nihulatzia (ניהולציה) |
| **Document ID** | DOC-02 |
| **Phase** | 2: Requirements Analysis |
| **Version** | 0.1 |
| **Status** | Draft, awaiting review (5-perspective review) and Product Owner approval |
| **Scope** | MVP v1.0 (F-01 to F-09) |
| **Date** | 2026-11-15 |

---

## 1. Introduction

### 1.1 Purpose
This document specifies *what* the MVP must do, in testable terms. Each requirement has a unique ID
and is verified by at least one system-level test (Gherkin scenario), per the V-Model.

### 1.2 Scope
Covers the MVP features F-01 to F-09 defined in [Vision & Scope](01-vision-and-scope.md).
Roadmap features (F-10 to F-20) are out of scope for this version of the SRS.

### 1.3 Definitions

| Term | Meaning |
|---|---|
| Task | A to-do item belonging to a project. May contain sub-tasks |
| Sub-task | A to-do item belonging to exactly one task. Cannot contain children |
| Item | A task or a sub-task |
| Status | One of: **To do** (Hebrew UI: לבצע), **In progress** (עובד על זה), **Done** (סיימתי) |
| Status circle | The tappable control on each item that shows and changes its status |
| Day rollover | The first moment the app is launched or returns to the foreground on a calendar day later than the last such moment. Days use the device's local time; a day starts at 00:00 |
| Archive | A separate screen holding completed items until they are purged |
| Occurrence day | A day on which a recurring task is scheduled (every day, or selected weekdays) |

### 1.4 Requirement format
- **ID:** `REQ-nnn`, grouped in blocks of ten per feature (F-02 → REQ-01x, F-03 → REQ-03x, …)
- **Priority (MoSCoW, proposed):** M = Must, S = Should, C = Could
- **Verification:** T = Test, I = Inspection, D = Demonstration
- **Source:** the scope item (F-xx) or decision (DEC-xx) the requirement comes from

---

## 2. Overall Description

### 2.1 Product perspective
A standalone, offline Android app. It has no server, no accounts, and no network communication of its own.

### 2.2 User
A single user (the Product Owner), using the app as a personal task manager throughout the day.

### 2.3 Operating environment

| Item | Value |
|---|---|
| Reference device | OnePlus Nord 5, OxygenOS 16 (Android 16, API 36) |
| Minimum Android version | Android 8.0 (API 26), proposed |
| Test environments | Reference device + Android Emulator |

### 2.4 Constraints
- Native Kotlin + Jetpack Compose; local persistence with Room (DEC-11)
- Hebrew UI, right-to-left; light theme only (DEC-08, DEC-12)
- No sorting; manual order is canonical (DEC-06)

### 2.5 Assumptions
- Android Auto Backup is enabled on the device's Google account.
- The device clock and timezone are correct.

---

## 3. Functional Requirements

### 3.1 F-01: Default project and first launch

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-001 | On first launch, the app shall create exactly one project, which is the only project in the MVP | F-01 | M | T |
| REQ-002 | The app shall open directly on the task list of the default project | F-01 | M | T |
| REQ-003 | On first launch, the task list shall be empty (no sample data) | DEC-40 | M | T |
| REQ-004 | When the task list contains no tasks, the app shall show an empty-state message reading "תתחיל כאן..." that points to the add-task action | DEC-39 | M | T |

### 3.2 F-02: Tasks

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-010 | The user shall be able to create a task by entering a title | F-02 | M | T |
| REQ-011 | A new task shall have status To do | F-02 | M | T |
| REQ-012 | A new task shall be added at the top of the list (OI-06) | F-02 | M | T |
| REQ-013 | A title consisting only of whitespace shall not create a task; leading and trailing whitespace shall be trimmed | F-02 | M | T |
| REQ-014 | A task title shall be limited to 150 characters; input beyond 150 shall not be accepted, and pasted text shall be truncated to 150 | DEC-38 | M | T |
| REQ-015 | The user shall be able to rename a task. The same rules as REQ-013 and REQ-014 apply; an empty rename shall restore the previous title | F-02 | M | T |
| REQ-016 | The user shall be able to delete a task without a confirmation dialog. Deleting a task deletes its sub-tasks (ST-05) | DEC-35 | M | T |
| REQ-017 | After a deletion, the app shall show an Undo action for 8 seconds. Undo shall restore the item exactly: title, status, position, sub-tasks, and recurrence | DEC-35 | M | T |
| REQ-018 | Only the most recent deletion can be undone. A new deletion while Undo is shown shall make the previous deletion final | DEC-35 | M | T |
| REQ-019 | Titles shall support Hebrew, English, digits, and emoji, including mixed-direction text, and shall display in the correct reading order | DEC-12 | M | T |

### 3.3 F-03: Sub-tasks

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-030 | The user shall be able to add a sub-task to a task by entering a title. REQ-013 and REQ-014 apply | F-03 | M | T |
| REQ-031 | A new sub-task shall have status To do and shall be added at the end of its task's sub-task list | F-03 | M | T |
| REQ-032 | The user shall be able to rename and delete a sub-task. REQ-015, REQ-017, and REQ-018 apply (OI-09) | F-03 | M | T |
| REQ-033 | Sub-tasks shall be displayed grouped under their parent task | F-03 | M | D |
| REQ-034 | A sub-task shall not be able to contain sub-tasks (maximum depth: project → task → sub-task) | DEC-02 | M | T |

### 3.4 F-04: Statuses

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-040 | Every task and sub-task shall have exactly one of three statuses: To do, In progress, Done | DEC-03, DEC-13 | M | T |
| REQ-041 | Tapping an item's status circle shall advance its status in the cycle To do → In progress → Done → To do | DEC-32 | M | T |
| REQ-042 | Each status shall have a distinct visual state. Done items shall be shown struck through and dimmed | F-04 | M | D |
| REQ-043 | Every status change shall be saved immediately, with no explicit save action | F-04 | M | T |
| REQ-044 | The status circle shall have an accessibility label stating the item's current status | F-04 | S | I |

### 3.5 F-05: Status propagation

The rules are defined in §4 (ST-01 to ST-10). Each rule is a requirement.

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-050 | The app shall apply rules ST-01 to ST-10 exactly as defined in §4 | DEC-14, DEC-28 to DEC-31 | M | T |
| REQ-051 | Rules shall be applied once per user action (event-driven), not continuously | DEC-30 | M | T |

### 3.6 F-06: Manual ordering

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-060 | The user shall be able to reorder tasks in the list by drag and drop | F-06 | M | T |
| REQ-061 | The user shall be able to reorder sub-tasks within their parent task by drag and drop | F-06 | M | T |
| REQ-062 | A sub-task shall not be draggable into another task, and shall not be promotable to a task | F-06 | M | T |
| REQ-063 | The order of tasks and sub-tasks shall be saved immediately and restored after app restart | F-06 | M | T |
| REQ-064 | The app shall not provide any sorting function. Order changes only by drag and drop or by the insertion rules (REQ-012, REQ-031) | DEC-06 | M | I |
| REQ-065 | Drag and drop shall behave correctly in the right-to-left layout | F-06 | M | T |

### 3.7 F-07: Recurring tasks

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-070 | The user shall be able to set a task as recurring: daily, or weekly on one or more selected weekdays (Sunday to Saturday) | F-07 | M | T |
| REQ-071 | The user shall be able to edit or remove a task's recurrence | F-07 | M | T |
| REQ-072 | Recurrence shall be available on tasks only, not on sub-tasks | DEC-37 | M | T |
| REQ-073 | A recurring task shall show a recurrence indicator in the list | F-07 | M | D |
| REQ-074 | When a recurring task becomes Done, the app shall create an archive record of that occurrence (title, sub-task titles, completion date and time) | DEC-20 | M | T |
| REQ-075 | A Done recurring task shall stay in its list position, shown as Done, until its next occurrence day (OI-07) | DEC-20 | M | T |
| REQ-076 | At the day rollover into an occurrence day, a Done recurring task shall reset to To do, together with all its sub-tasks, keeping its list position | DEC-20, DEC-36 | M | T |
| REQ-077 | If several occurrence days passed since the last rollover, the reset shall happen once | DEC-20 | M | T |
| REQ-078 | A recurring task that is not Done at an occurrence day shall stay unchanged (no reset, no duplicate) | DEC-20 | M | T |
| REQ-079 | Recurring tasks shall never be moved to the archive themselves; only their occurrence records (REQ-074) | DEC-20 | M | T |

### 3.8 F-08: Archive

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-080 | A non-recurring Done task shall stay in the list until the next day rollover, and shall then move to the archive together with its sub-tasks | DEC-33 | M | T |
| REQ-081 | A task reopened before the day rollover shall not be archived | DEC-33 | M | T |
| REQ-082 | The archive shall be reachable from the task list screen (OI-12) and shall list archived items newest first, each with its completion date | F-08 | M | T |
| REQ-083 | The user shall be able to restore an archived task to the task list. A restored task is placed at the top of the list with status To do; its sub-tasks keep their statuses (OI-08) | DEC-34 | M | T |
| REQ-084 | Occurrence records of recurring tasks shall be view-only (cannot be restored) | DEC-20 | M | T |
| REQ-085 | Archived items shall be permanently deleted 30 days after being archived. In the MVP the period is fixed; it becomes configurable with the Settings screen (F-12) | DEC-05 | M | T |
| REQ-086 | Purging shall be evaluated at every day rollover | DEC-05 | M | T |
| REQ-087 | The user should be able to delete an archived item manually | F-08 | S | T |

### 3.9 F-09: Automatic backup

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-090 | All app data shall be included in Android Auto Backup | DEC-07 | M | I |
| REQ-091 | After reinstalling the app on a device signed in to the same Google account, all data shall be restored: tasks, sub-tasks, statuses, order, recurrence, and archive | DEC-07, SC-03 | M | T |

### 3.10 General UI

| ID | Requirement | Source | Pri | Ver |
|---|---|---|---|---|
| REQ-100 | All UI text shall be in Hebrew, with a right-to-left layout | DEC-12 | M | I |
| REQ-101 | The app shall always use a light theme, regardless of the system dark-mode setting | DEC-08 | M | T |
| REQ-102 | The app shall run in portrait orientation only (OI-10) | | M | T |

---

## 4. Status Rules

### 4.1 Task status model

```mermaid
stateDiagram-v2
    [*] --> ToDo: create
    ToDo --> InProgress: tap / ST-04
    InProgress --> Done: tap / ST-01
    Done --> ToDo: tap (ST-06)
    Done --> InProgress: ST-03 / ST-07
    ToDo --> Done: ST-08
    Done --> ToDo: recurrence reset (REQ-076)
    Done --> [*]: archived at day rollover (REQ-080)
```

### 4.2 Propagation rules

| ID | Trigger (user action) | Condition | Result |
|---|---|---|---|
| ST-01 | A sub-task becomes Done | All sub-tasks of the task are now Done | The task becomes Done |
| ST-02 | A task becomes Done (by tap) | | All its sub-tasks become Done |
| ST-03 | A sub-task changes from Done to another status | The task is Done | The task becomes In progress |
| ST-04 | A sub-task becomes In progress | The task is To do | The task becomes In progress |
| ST-05 | A task is deleted | | All its sub-tasks are deleted |
| ST-06 | A task changes from Done to To do (by tap) | | Sub-tasks keep their statuses; ST-01 is not re-applied |
| ST-07 | A sub-task is added | The task is Done | The task becomes In progress |
| ST-08 | A sub-task is deleted | At least one sub-task remains, and all remaining sub-tasks are Done | The task becomes Done *(proposed, OI-13)* |
| ST-09 | | The task has no sub-tasks | The task's status changes only by the user |
| ST-10 | Any rule result | | A status change produced by a rule does not trigger further rules (no chains) |

---

## 5. Data Requirements (logical)

Physical schema is defined in Phase 3. The MVP must persist at least:

| Entity | Attributes |
|---|---|
| Project | id, name, created at |
| Task | id, project id, title (1–150 chars), status, position, recurrence (none / daily / weekly + weekdays), created at, updated at, completed at |
| Sub-task | id, task id, title (1–150 chars), status, position, created at, updated at |
| Archive entry | id, type (archived task / recurrence record), snapshot (title, sub-tasks with statuses), completed at, archived at |
| App state | date of the last day rollover |

---

## 6. Non-Functional Requirements

| ID | Category | Requirement | Pri | Ver |
|---|---|---|---|---|
| NFR-01 | Performance | Cold start to an interactive task list in under 2 seconds on the reference device | S | T |
| NFR-02 | Performance | A list of 300 tasks with 5 sub-tasks each shall scroll and drag without visible lag | S | T |
| NFR-03 | Reliability | No data loss when the app is killed, force-stopped, or the device restarts at any point after a change | M | T |
| NFR-04 | Privacy | The app shall not declare the INTERNET permission and shall contain no analytics or tracking | M | I |
| NFR-05 | Usability | Touch targets shall be at least 48 dp | M | I |
| NFR-06 | Accessibility | All interactive elements shall have TalkBack labels | S | I |
| NFR-07 | Compatibility | Supports Android 8.0 (API 26) and above; fully tested on Android 16 | M | T |
| NFR-08 | Maintainability | Status rule logic (§4) shall be covered by automated unit tests, 100% of rules | M | I |
| NFR-09 | Maintainability | Every database schema change after v1.0 shall ship with a tested migration | M | T |

---

## 7. Open Questions

Resolved from Vision & Scope: OI-02 → DEC-28; OI-03 → DEC-20.

| ID | Question | Proposed answer |
|---|---|---|
| OI-04 | Time estimate: show a total per project? | Post-MVP, decide with F-16 |
| OI-05 | Notes / description in the MVP? | Post-MVP (F-17) |
| OI-06 | New tasks at the top or bottom of the list? | Top |
| OI-07 | Between occurrences, show a Done recurring task (struck through) or hide it? | Show |
| OI-08 | Restored task: position and status? | Top of the list, To do, sub-tasks unchanged |
| OI-09 | Undo for sub-task deletion too? | Yes, same mechanism |
| OI-10 | Portrait only? | Yes |
| OI-11 | Default project name (shown in the top bar) | "המשימות שלי" |
| OI-12 | Archive entry point in the MVP (no bottom menu yet) | Menu in the top bar |
| OI-13 | ST-08: deleting the last open sub-task completes the task? | Yes |

---

## 8. Approval (Phase 2 gate)

| Role | Name | Decision | Date |
|---|---|---|---|
| Product Owner | Gad | ☐ Approved ☐ Changes requested | |
