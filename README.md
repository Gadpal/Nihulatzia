# Nihulatzia (ניהולציה)

**A personal task manager for Android.**

Nihulatzia is a personal, offline-first to-do app for Android, built from scratch following a documented
**SDLC with a V-Model testing approach** and full **requirements-to-test traceability**.

> The app itself is simple on purpose. The point of this repository is the *process*:
> every requirement is traceable to a test, every decision is logged, and every phase
> ends with a quality gate.

---

## Why this project

| Goal | How it shows in this repo |
|---|---|
| Real product need | A task manager I use daily on my phone, built for availability and quick, dynamic changes |
| Project management | Phased SDLC, quality gates, decision log, time log, GitHub Milestones & Projects |
| Quality assurance | V-Model, Gherkin scenarios per requirement, traceability matrix, manual → automated testing, structured bug reports |

## Roles

| Role | Owner |
|---|---|
| Product Owner, Project Manager, QA Lead | Gad |
| Development | AI-assisted (Claude), reviewed and tested by QA |

## Process: SDLC + V-Model

```
 Vision & Scope  ───────────────────────────────►  User Acceptance Testing (UAT)
     Requirements (SRS + Gherkin)  ───────────►  System Testing
         Architecture & Design  ───────────►  Integration Testing
             Implementation  ───────────►  Unit Testing
```

Each left-side artifact defines how its right-side test level is verified.
Phases end with a gate (approval) before the next phase begins.

## Current status

**Phase 1 (Inception & Planning): complete, gate approved 2026-11-15.**
**Phase 2 (Requirements Analysis): in progress.**
See [`docs/00-sdlc-checklist.md`](docs/00-sdlc-checklist.md) for live progress.

## Documentation

| Document | Purpose |
|---|---|
| [SDLC checklist](docs/00-sdlc-checklist.md) | Phase-by-phase progress |
| [Vision & Scope](docs/01-vision-and-scope.md) | Problem, vision, MVP scope, roadmap, risks |
| [Decision log](docs/decision-log.md) | Every product / technical decision and its rationale |
| [Traceability matrix](docs/traceability-matrix.md) | Scope → requirement → test → result |
| [Time log](docs/time-log.md) | Effort per phase |
| [Feature files](features/) | Gherkin scenarios (from Phase 2) |

## Tech stack

Kotlin · Jetpack Compose · Room (SQLite) · AlarmManager (post-MVP reminders) · Android Auto Backup

## Repository structure

```
.
├── README.md
├── docs/                    # SDLC documentation
├── features/                # Gherkin feature files
├── .github/ISSUE_TEMPLATE/  # Bug report template
└── app/                     # Android Studio project (from Phase 4)
```
