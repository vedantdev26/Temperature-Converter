# Enhancement Backlog — Temperature-Converter

Repo: `vedantdev26/Temperature-Converter`  
Date: 2026-12-07

Scoring guidance used:
- **Priority**: P0 (high) / P1 (medium) / P2 (low)
- **Complexity**: S (small) / M (medium) / L (large)

---

## TC-ENH-001 — Robust numeric input validation & friendly errors
- **Current behavior**: User input is taken from an input field and converted; invalid input likely leads to `NaN` output or silent failure.
- **Gap / problem**: Poor UX and correctness risk for empty strings, whitespace, non-numeric values, or extremely large values.
- **Proposed improvement**:
  - Validate input on submit (and optionally on input).
  - Display an inline error message (not `alert`) and prevent conversion until valid.
  - Normalize input (trim, allow leading `+/-`, allow decimals).
- **Business value**: Higher trust in results; fewer confusing states.
- **Technical impact**: Small additions in `script.js` and a small UI area in `index.html` + styles.
- **Priority**: P0
- **Estimated complexity**: S
- **Risks**: Overly strict parsing could reject legitimate formats; mitigate via clear help text.
- **Evidence / references**: `script.js`, `index.html`

## TC-ENH-002 — Clarify unit selection & labels (C/F/K) + improve result formatting
- **Current behavior**: UI likely has a dropdown/radio for units; result may display with many decimals or no unit suffix.
- **Gap / problem**: Users may misinterpret which unit is input vs output; output formatting inconsistent.
- **Proposed improvement**:
  - Explicit “From” and “To” unit selectors.
  - Format output to a reasonable precision (e.g., 2 decimals) with a unit suffix.
  - Optionally show formula used.
- **Business value**: Reduced user confusion; better UX.
- **Technical impact**: Moderate changes to `index.html` + `script.js`.
- **Priority**: P0
- **Estimated complexity**: M
- **Risks**: UI changes may break existing styling; mitigate by incremental layout changes.
- **Evidence / references**: `index.html`, `style.css`, `script.js`

## TC-ENH-003 — Add Kelvin support (if not present) and absolute-zero validation
- **Current behavior**: App converts between two units (commonly C↔F).
- **Gap / problem**: Missing Kelvin reduces usefulness; no physics-based validation (e.g., below absolute zero).
- **Proposed improvement**:
  - Add Kelvin conversions.
  - Validate that Kelvin >= 0 and Celsius/Fahrenheit >= absolute zero equivalents.
- **Business value**: Increased feature completeness and learning value.
- **Technical impact**: Small–medium changes in `script.js` and UI.
- **Priority**: P1
- **Estimated complexity**: M
- **Risks**: Requires clear messaging for invalid ranges.
- **Evidence / references**: `script.js`, `index.html`

## TC-ENH-004 — Accessibility pass (labels, keyboard, aria-live)
- **Current behavior**: Basic HTML; accessibility support unknown/minimal.
- **Gap / problem**: Screen reader users may not understand inputs/outputs; keyboard navigation may be suboptimal.
- **Proposed improvement**:
  - Ensure each input has an associated `<label for>`.
  - Add `aria-live="polite"` to the result area.
  - Ensure button is reachable and has clear focus styles.
  - Add reduced-motion CSS handling.
- **Business value**: Broader usability; better quality.
- **Technical impact**: Small changes to `index.html` and `style.css`.
- **Priority**: P1
- **Estimated complexity**: S
- **Risks**: Minimal.
- **Evidence / references**: `index.html`, `style.css`

## TC-ENH-005 — Add “swap units” and “reset” actions
- **Current behavior**: Manual selection changes required for reverse conversions.
- **Gap / problem**: Extra clicks; repetitive usage.
- **Proposed improvement**:
  - Add a swap button to flip From/To.
  - Add Reset to clear input, output, and errors.
- **Business value**: Faster conversions; better UX.
- **Technical impact**: Small UI + JS changes.
- **Priority**: P1
- **Estimated complexity**: S
- **Risks**: Ensure swap keeps validation consistent.
- **Evidence / references**: `index.html`, `script.js`

## TC-ENH-006 — Extract pure conversion functions + basic unit tests
- **Current behavior**: Conversion is tied to DOM events.
- **Gap / problem**: Hard to test; risk of regressions.
- **Proposed improvement**:
  - Refactor conversion formulas into pure functions.
  - Add minimal tests (Node + Vitest/Jest) verifying known conversions.
- **Business value**: Confidence; easier future enhancements.
- **Technical impact**: Adds dev tooling; no runtime dependency.
- **Priority**: P1
- **Estimated complexity**: M
- **Risks**: Tooling adds complexity for beginners; keep optional and documented.
- **Evidence / references**: `script.js`

## TC-ENH-007 — Add CI workflow for lint/format/test
- **Current behavior**: No automation.
- **Gap / problem**: Inconsistent formatting; errors slip in.
- **Proposed improvement**:
  - Add GitHub Actions workflow to run formatting check + tests on PRs.
- **Business value**: Prevent regressions; professionalism.
- **Technical impact**: Adds `.github/workflows/*` and (optionally) `package.json`.
- **Priority**: P2
- **Estimated complexity**: M
- **Risks**: CI failures if configuration not aligned with local dev.
- **Evidence / references**: repo lacks `.github/workflows`.

## TC-ENH-008 — Documentation improvements (usage, screenshots, formulas)
- **Current behavior**: README is minimal.
- **Gap / problem**: New users don’t know features/constraints.
- **Proposed improvement**:
  - Add usage instructions.
  - Add formulas and examples.
  - Add screenshot and GitHub Pages link.
- **Business value**: Better discoverability; easier adoption.
- **Technical impact**: Docs-only.
- **Priority**: P2
- **Estimated complexity**: S
- **Risks**: None.
- **Evidence / references**: `README.md`.
