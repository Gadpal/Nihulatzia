# GitHub Setup

One-time setup for the repository, Milestones, labels, and project board.

## 1. Create the repository
1. On GitHub (account `Gadpal`): **New repository**
2. Name: `Nihulatzia`, visibility **Public**
3. Do **not** add a README, .gitignore, or license (they come from this package; Android Studio generates `.gitignore` in Phase 4)
4. Upload the contents of this package, keeping the folder structure
   (`.github/` is a hidden folder; make sure it is included)

## 2. Milestones (Issues → Milestones → New milestone)

| Milestone | Description |
|---|---|
| M1: Inception & Planning | Vision, scope, decisions |
| M2: Requirements | SRS, Gherkin, review, MVP freeze |
| M3: Design | Architecture, data model, UX/UI |
| M4: Implementation | MVP development in batches |
| M5: Testing | Test plan, execution, UAT, automation |
| M6: Deployment | Release APK, GitHub Release |
| M7: Maintenance | Docs, backlog, retrospective |

## 3. Labels (Issues → Labels)

Delete GitHub's default labels first. Each row is a separate label.
Phases are tracked by Milestones, not labels.

| Label | Description | Color |
|---|---|---|
| `type:bug` | Defect found in testing | `#d73a4a` |
| `type:requirement` | Requirement / user story | `#0e8a16` |
| `type:task` | Work item | `#1d76db` |
| `type:docs` | Documentation | `#c5def5` |
| `severity:critical` | Crash, data loss, no workaround | `#b60205` |
| `severity:high` | Major feature broken | `#e99695` |
| `severity:medium` | Feature works partially, workaround exists | `#fbca04` |
| `severity:low` | Cosmetic / minor | `#fef2c0` |

## 4. Project board (Projects → New project → Board)
Columns: **To do · In progress · Done** (same statuses as the app).

## 5. First commit message (suggestion)
```
docs: Phase 1 - vision & scope, decision log, SDLC checklist
```
