# Vision & Scope

| | |
|---|---|
| **Product** | Nihulatzia (ניהולציה) |
| **Document ID** | DOC-01 |
| **Phase** | 1: Inception & Planning |
| **Version** | 1.0 |
| **Status** | Approved (2026-11-15) |
| **Owner** | Gad (Product Owner) |
| **Date** | 2026-11-12 |

---

## 1. Purpose

This document defines *why* the app exists, *who* it is for, and *what* is in and out of scope.
It is the top of the V-Model: User Acceptance Testing (UAT) is derived from the success
criteria in §8.

## 2. Background and problem statement

I already use a desktop task manager I built for work (Palantír, Electron, Windows).
It works well at a desk, but it does not fit my current reality:

- **Availability:** most of my day is on my phone, not at a computer.
- **Dynamics:** I need to capture, reorder, and update tasks quickly, on the go.
  The desktop app feels too static for personal life management.

**Problem statement:**
> I need a personal task manager that is always in my pocket and lets me reshape my
> task list as fast as my day changes.

## 3. Vision statement

> **For** myself, **who** manages personal tasks mostly from my phone,
> **the** app **is** an offline Android task manager
> **that** lets me organize projects, tasks, and sub-tasks and reorder them by hand in seconds.
> **Unlike** generic to-do apps or my desktop tool, **it** is shaped around how I actually
> work: a hand-ordered list, a Hebrew interface, and no clutter.

## 4. Target user

A single user (the Product Owner). No accounts, no sharing, no multi-user scenarios.

## 5. Platform and constraints

| Area | Constraint |
|---|---|
| Platform | Android, native (Kotlin + Jetpack Compose) |
| Reference device | OnePlus Nord 5, OxygenOS 16 (Android 16) |
| Test environments | Physical reference device + Android Emulator |
| Connectivity | Fully offline. No network required for any feature |
| Data storage | Local database (Room / SQLite) on the device |
| UI language | Hebrew, right-to-left (RTL) |
| Theme | Light theme only, regardless of the system dark-mode setting |
| Documentation language | English |

## 6. Scope

### 6.1 MVP (v1.0)

| ID | Feature | Notes |
|---|---|---|
| F-01 | Single default project | The app opens directly on this project's task list |
| F-02 | Tasks: create, rename, delete | |
| F-03 | Sub-tasks: create, rename, delete | Hierarchy is fixed at 3 levels: Project → Task → Sub-task |
| F-04 | Statuses: **To do → In progress → Done** | Applies to tasks *and* sub-tasks independently |
| F-05 | Status propagation rules | All sub-tasks Done → task becomes Done. Task marked Done → all its sub-tasks become Done. Deleting a task deletes its sub-tasks |
| F-06 | Manual ordering via drag and drop | Tasks within the list; sub-tasks within their task. Manual order is the only order (no sorting) |
| F-07 | Recurring tasks | Daily, or weekly on selected weekdays |
| F-08 | Archive with auto-purge | Done tasks move to an archive; auto-deleted after 30 days (configurable) |
| F-09 | Automatic backup | Android Auto Backup to Google Drive (silent, restores on reinstall / new device) |

### 6.2 Roadmap (post-MVP, order to be prioritized in Phase 2)

| ID | Feature | Notes |
|---|---|---|
| F-10 | Multiple projects | |
| F-11 | Corkboard home screen | Each project is a yellow sticky note in handwriting style. Up to 4 notes, then a "More" button opening a scrollable screen. Tapping a note opens its task list |
| F-12 | Bottom navigation menu | "On the agenda" (preset status filters, e.g. *In progress*), Quick add, Settings, About |
| F-13 | Reminders | Multiple exact-time reminders per task |
| F-14 | Due date and time | Optional fields |
| F-15 | Priority | 3 levels, shown as color only |
| F-16 | Time estimate | Minutes and hours |
| F-17 | Notes / description | Free text per task |
| F-18 | Move task between projects | |
| F-19 | Manual backup export / import | User-visible file in a Google Drive folder |

### 6.3 Backlog (nice to have)

| ID | Feature |
|---|---|
| F-20 | Tags (cross-project labels) |

### 6.4 Out of scope

- Multiple users, sharing, collaboration
- Cloud sync between devices (backup only)
- iOS, web, or desktop versions
- Dark theme
- Sorting (manual order is canonical; views only *filter*)
- Integration with Palantír (separate product)

## 7. Key decisions

All decisions and their rationale are recorded in the [decision log](decision-log.md).

## 8. Success criteria (basis for UAT)

| ID | Criterion |
|---|---|
| SC-01 | Every MVP feature (F-01 to F-09) passes its UAT scenarios on the reference device |
| SC-02 | 100% of MVP requirements are traced to at least one passed test |
| SC-03 | A backup/restore test (reinstall the app) loses zero data |
| SC-04 | Zero open Critical / High severity bugs at release |
| SC-05 | The Product Owner uses the app as the primary personal task manager for 14 consecutive days |

## 9. Assumptions

- The reference device stays available for testing throughout the project.
- Android Auto Backup is enabled on the device's Google account.
- Effort is variable (roughly 30 minutes to 2 hours per day); there is no fixed deadline.
  Effort is tracked in the [time log](time-log.md).

## 10. Risks

| ID | Risk | Impact | Mitigation |
|---|---|---|---|
| R-01 | OxygenOS aggressive battery optimization delays or kills scheduled alarms | High (for F-13 reminders) | Spike test on the reference device before implementing reminders; guide the user to exempt the app from battery optimization |
| R-02 | Drag and drop on nested lists in an RTL layout is complex in Compose | Medium | Prototype early in Phase 4; dedicated test scenarios for RTL drag direction |
| R-03 | Status propagation rules create edge cases (e.g. reopening a sub-task of a Done task) | Medium | Define all transitions as a state table in Phase 2; cover each with a Gherkin scenario |
| R-04 | Data loss on schema change in later versions | High | Room migrations with migration tests from v1.0 onward |
| R-05 | Scope creep from the roadmap into the MVP | Medium | MVP is frozen at the Phase 2 gate; new ideas go to the backlog |

## 11. Open items (to resolve in Phase 2)

| ID | Question |
|---|---|
| ~~OI-01~~ | ~~App name~~. Resolved: **Nihulatzia** (DEC-25) |
| OI-02 | If a sub-task of a Done task is reopened, what does the parent become? (Proposed: *In progress*) |
| OI-03 | Recurring tasks: confirm the proposed reset-in-place behavior (DEC-20) |
| OI-04 | Time estimate (F-16): show a total per project? |
| OI-05 | Notes (F-17): move into the MVP? |

## 12. Approval (Phase 1 gate)

| Role | Name | Decision | Date |
|---|---|---|---|
| Product Owner | Gad | ☑ Approved | 2026-11-15 |
