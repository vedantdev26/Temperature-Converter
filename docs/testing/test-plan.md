# Test Plan — Temperature Converter (QA Scope: COD-2, COD-10..COD-16)

> **Execution status:** NOT RUN (test assets only).  
> **Constraints:** No application-code changes. No dependency installs. No configuration changes without approval.

## 1. Scope

### In scope (Jira)
- **COD-2** — TC-ENH-001: Robust numeric input validation + friendly inline errors
- **COD-10** — TC-ENH-002: Clear “From/To” unit selectors + consistent result formatting with units
- **COD-11** — TC-ENH-003: Kelvin support + absolute-zero validation
- **COD-12** — TC-ENH-004: Accessibility pass (labels, keyboard focus, aria-live, reduced motion)
- **COD-13** — TC-ENH-005: Swap units + Reset actions
- **COD-14** — TC-ENH-006: Extract pure conversion functions + basic unit tests
- **COD-15** — TC-ENH-007: CI workflow for lint/format/test
- **COD-16** — TC-ENH-008: README improvements

### Out of scope
- Performance/load testing
- Cross-browser matrix beyond what Playwright supports by default (until execution is approved)
- Visual regression testing (no baseline snapshots created)

## 2. System under test (SUT)
- Repo: `vedantdev26/Temperature-Converter`
- Current structure indicates a static web app:
  - `index.html`
  - `style.css`
  - `script.js`
- **No Node toolchain detected** (no `package.json` on main at time of writing). Therefore Playwright assets are provided **as scripts only**.

## 3. Test strategy

### 3.1 Manual test strategy (primary)
Because the project does not currently include a runnable test harness, the primary validation is manual/exploratory plus scripted guidance:
- Use the Gherkin scenarios in `docs/testing/test-cases.feature` as the manual runbook.

### 3.2 Automated test strategy (secondary; future execution)
Playwright scripts are provided under `tests/playwright/` as a starting point.
- They assume a local URL (example): `http://localhost:5500/index.html`
- The scripts require Playwright to be installed/executed by the user/CI later.

## 4. Environments

### Local (expected)
- Any static file server (VS Code Live Server, `python -m http.server`, etc.)
- A base URL must be supplied at runtime when executing scripts:
  - `BASE_URL=http://localhost:5500 npx playwright test` (example only; **NOT executed**)

## 5. Entry / Exit criteria

### Entry criteria (before execution)
- Confirm the canonical run URL and how the app is served locally.
- Confirm final UX requirements for:
  - numeric parsing rules (allow commas? allow leading/trailing spaces?)
  - output formatting / rounding rules
  - “absolute zero” behavior (block vs warn)

### Exit criteria (for COD-2..COD-16)
- All scenarios in `test-cases.feature` executed and recorded in `test-execution-report.md` with evidence links (screenshots/logs) — **not done in this change**.

## 6. Risks and mitigations
- **Unknown DOM selectors** may change during implementation.
  - Mitigation: scripts attempt to locate inputs by label/text and fall back to common selectors.
- **Accessibility requirements** can be subjective.
  - Mitigation: define objective checks (label association, focus visibility, `aria-live` updates).

## 7. Deliverables
- `docs/testing/test-cases.feature` — Gherkin scenarios for COD-2..COD-16
- `docs/testing/test-plan.md` — this plan
- `docs/testing/test-execution-report.md` — execution report template marked NOT RUN
- `tests/playwright/*.spec.js` — Playwright scripts (not executed)

## 8. Approval needed before any further changes
- Permission to install Playwright or add `package.json` / CI workflows.
- Permission to modify existing configuration files.
