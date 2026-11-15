# SDLC Checklist

Live progress tracker. Updated at the end of every step.

Legend: `[x]` done · `[ ]` open · ⏳ current phase · ✋ gate (Product Owner approval)

## Phase 1: Inception & Planning ✅
- [x] Study reference material (Palantír desktop app)
- [x] Problem statement and vision
- [x] Target user and platform
- [x] MVP scope and roadmap
- [x] Methodology and artifacts (DEC-09, DEC-10)
- [x] Vision & Scope document ([DOC-01](01-vision-and-scope.md))
- [x] Decision log, time log, traceability matrix skeleton
- [x] Choose app name: Nihulatzia (DEC-25)
- [x] Create GitHub repository and upload files ([setup guide](github-setup.md))
- [x] ✋ Gate: Vision & Scope approved (2026-11-15)

## Phase 2: Requirements Analysis ⏳
- [x] Software Requirements Specification (SRS) draft v0.1 ([DOC-02](02-srs.md))
- [x] Status transition table (incl. propagation edge cases), SRS §4
- [ ] User stories and Gherkin scenarios per requirement
- [ ] Requirements review through 5 perspectives: PM → Project Manager → BE → FE → UX
- [ ] MoSCoW prioritization; MVP frozen
- [ ] Resolve open items (OI-02, OI-03 done; OI-04 to OI-13 open)
- [ ] Traceability: scope → requirements
- [ ] ✋ Gate: requirements approved

## Phase 3: Design
- [ ] Architecture (layers, modules)
- [ ] Data model and Room migration strategy
- [ ] UX flows and screens (Claude Design)
- [ ] UI: palette, typography, RTL, light theme
- [ ] Traceability: requirements → design
- [ ] ✋ Gate: design approved

## Phase 4: Implementation
- [ ] Android Studio project setup
- [ ] Development in batches; each batch built, tested, approved
- [ ] Traceability: design → code

## Phase 5: Testing
- [ ] Test plan
- [ ] Manual test cases and execution
- [ ] UAT on the reference device
- [ ] Automation: unit tests, Compose UI tests
- [ ] Bug tracking in GitHub Issues
- [ ] Traceability: requirements → tests → results

## Phase 6: Deployment
- [ ] Signed release APK
- [ ] GitHub Release with release notes
- [ ] Backup / restore verification (SC-03)

## Phase 7: Maintenance
- [ ] README and developer guide finalized
- [ ] Backlog for the next version
- [ ] Retrospective
