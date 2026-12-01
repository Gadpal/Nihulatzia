# Decision Log

Every product and technical decision, with its rationale, so nothing gets silently re-decided.

**Status values:** `Approved` (Product Owner confirmed) · `Proposed` (awaiting confirmation)

| ID | Date | Decision | Rationale | Status |
|---|---|---|---|---|
| DEC-01 | 2026-11-12 | New Android app for personal life, single user, offline. Separate from Palantír | Availability: most of the day is spent on the phone; the desktop app is too static for personal use | Approved |
| DEC-02 | 2026-11-12 | Fixed 3-level hierarchy: Project → Task → Sub-task. Sub-tasks have their own status | Real structure without unbounded nesting | Approved |
| DEC-03 | 2026-11-12 | Statuses: To do → In progress → Done | Simple, covers the real workflow | Approved |
| DEC-04 | 2026-11-12 | Tags are nice-to-have, backlog only | Projects are enough for the MVP | Approved |
| DEC-05 | 2026-11-12 | Done tasks go to an archive and are auto-deleted after 30 days (configurable) | Keeps a short record without using storage forever | Approved |
| DEC-06 | 2026-11-12 | No sorting. Manual drag order is canonical; views only filter | Sorting would override manual ordering | Approved |
| DEC-07 | 2026-11-12 | Backup to Google Drive: automatic (Android Auto Backup) + manual export/import file | Silent safety net plus a user-visible, versionable copy | Approved |
| DEC-08 | 2026-11-12 | Light theme only, ignoring the system dark-mode setting | Fits the corkboard / sticky-note visual concept | Approved |
| DEC-09 | 2026-11-12 | Hybrid SDLC with V-Model testing, full traceability, dynamic gates (phases may be merged at the Product Owner's call) | Showcases PM and QA process; stays flexible | Approved |
| DEC-10 | 2026-11-12 | All artifacts live in GitHub: `docs/`, `features/`, Issues, Projects, Milestones, time log | Single source of truth and a public portfolio piece | Approved |
| DEC-11 | 2026-11-12 | Stack: Kotlin, Jetpack Compose, Room, AlarmManager | Native Android, offline-first, exact-time alarms | Approved |
| DEC-12 | 2026-11-12 | UI in Hebrew (RTL). Visual design done with Claude Design | | Approved |
| DEC-13 | 2026-11-12 | Removed the "Planning" status | No practical difference from "To do" | Approved |
| DEC-14 | 2026-11-12 | Status propagation: all sub-tasks Done → task Done; task Done → all sub-tasks Done; delete task → delete sub-tasks | Keeps parent and child consistent | Approved |
| DEC-15 | 2026-11-12 | Roles: Gad = Product Owner, PM, QA. Development is AI-assisted (Claude) | Focus on PM and QA skills | Approved |
| DEC-16 | 2026-11-12 | Documentation in English; chat in Hebrew | Public repository, international readers | Approved |
| DEC-17 | 2026-11-12 | Public repository under the `Gadpal` GitHub account. Claude prepares files; Gad commits | Portfolio visibility; Gad owns the history | Approved |
| DEC-18 | 2026-11-12 | MVP = single project, tasks, sub-tasks, statuses, drag and drop, recurrence, archive, auto backup. No priority, reminders, due dates, or corkboard | Smallest version that is useful daily | Approved |
| DEC-19 | 2026-11-12 | Test on the physical reference device (OnePlus Nord 5, OxygenOS 16) and on the emulator | Real OEM behavior plus reproducible environments | Approved |
| DEC-20 | 2026-11-12 | Recurring tasks reset in place: on completion, a record goes to the archive; the task keeps its list position and returns to "To do" on its next occurrence day, with its sub-tasks reset | Creating a new copy would break the manual order | Approved (2026-11-15) |
| DEC-21 | 2026-11-12 | Moving a task between projects is a menu action, not drag and drop | Cross-screen drag is error-prone on a phone | Approved (2026-11-15) |
| DEC-22 | 2026-11-12 | Reminder notifications offer "Done" and "Snooze" (10 min / 1 hour) actions | Act on a reminder without opening the app | Approved (2026-11-15) |
| DEC-23 | 2026-11-12 | Priority: 3 levels, color-coded (post-MVP) | Low visual load | Approved |
| DEC-24 | 2026-11-12 | Corkboard shows up to 4 project notes plus a "More" button to a scrollable screen; notes are never shrunk | Readability of handwriting-style notes | Approved |
| DEC-25 | 2026-11-15 | App name: **Nihulatzia** (ניהולציה). Repository: `Gadpal/Nihulatzia` | Product Owner choice | Approved |
| DEC-26 | 2026-11-15 | Phase 1 gate passed: Vision & Scope v1.0 approved | | Approved |
| DEC-27 | 2026-11-15 | No `phase:*` labels; SDLC phase is tracked only by Milestones | Avoids duplicate bookkeeping | Approved |
| DEC-28 | 2026-11-15 | ST-03: reopening a sub-task of a Done task sets the task to In progress | Resolves OI-02 | Approved |
| DEC-29 | 2026-11-15 | ST-04: a sub-task moving to In progress sets a To do task to In progress | Work has started | Approved |
| DEC-30 | 2026-11-15 | Status rules are event-driven (applied once per user action). Manually reopening a Done task keeps its sub-tasks Done | Prevents a reopened task from closing itself again | Approved |
| DEC-31 | 2026-11-15 | ST-07: adding a sub-task to a Done task sets the task to In progress | New open work exists | Approved |
| DEC-32 | 2026-11-15 | Status changes by tapping the status circle: To do → In progress → Done → To do | Fast, one-handed | Approved |
| DEC-33 | 2026-11-15 | Done tasks stay in the list (struck through) until the first app open on the next day, then move to the archive | A task auto-completed by ST-01 does not vanish instantly | Approved |
| DEC-34 | 2026-11-15 | Archived tasks can be restored to the list | | Approved |
| DEC-35 | 2026-11-15 | Delete without confirmation, with an 8-second Undo (single slot) | Fast and still safe | Approved |
| DEC-36 | 2026-11-15 | The day boundary for resets and archiving is local midnight | | Approved |
| DEC-37 | 2026-11-15 | Only tasks can recur; sub-tasks reset together with their task | Keeps status rules simple | Approved |
| DEC-38 | 2026-11-15 | Title limit: 150 characters for tasks and sub-tasks | A full sentence without excessive wrapping on a phone | Approved |
| DEC-39 | 2026-11-15 | Empty-state message: "תתחיל כאן..." | | Approved |
| DEC-40 | 2026-11-15 | First launch shows an empty list, no sample data | Sample data would become clutter to delete | Approved |
| DEC-41 | 2026-11-15 | New tasks are added at the top of the list | Immediately visible after adding | Approved |
| DEC-42 | 2026-11-15 | A Done recurring task stays visible (struck through) until its next occurrence | The user sees what is coming back | Approved |
| DEC-43 | 2026-11-15 | A restored archived task returns to the top of the list as To do; its sub-tasks keep their statuses | | Approved |
| DEC-44 | 2026-11-15 | Sub-task deletion has the same 8-second Undo as tasks | Consistency | Approved |
| DEC-45 | 2026-11-15 | Portrait orientation only | | Approved |
| DEC-46 | 2026-11-15 | The default project is named "המשימות שלי" | | Approved |
| DEC-47 | 2026-11-15 | Archive is reached from a top-bar menu in the MVP; temporary until the bottom menu (F-12) | No bottom menu in the MVP | Approved |
| DEC-48 | 2026-11-15 | ST-08: deleting the last open sub-task completes the task when at least one Done sub-task remains | Consistent with ST-01 | Approved |
| DEC-49 | 2026-11-15 | Undo reverts the whole action, including status changes made by rules (e.g. ST-08) | Undo must return to the exact previous state | Proposed |
| DEC-50 | 2026-11-15 | Feature files refer to UI text by string-resource keys (e.g. `empty_state_start_here`), never by the Hebrew text itself; Hebrew test titles live in `features/test-data.md` | Test code stays English-only; Hebrew copy can change without breaking tests | Proposed |
