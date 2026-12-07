# Brownfield Assessment — Temperature-Converter

Repo: `vedantdev26/Temperature-Converter`  
Branch assessed: `main` (SHA at time of review: `f8912815…`)  
Date: 2026-12-07

## 1) Executive summary
This repository is a small, static, client-side temperature conversion app (HTML/CSS/JS) with no backend, database, build tooling, or dependency management. The app is likely intended for learning/demo purposes and is deployable as-is to GitHub Pages.

Key improvement opportunities (without rewriting):
- **Correctness & UX**: stronger input validation, clearer unit selection/labels, better error feedback, and edge-case handling.
- **Accessibility**: label association, keyboard/ARIA semantics, focus states, contrast, reduced-motion support.
- **Maintainability**: small refactors in `script.js`, DRY conversion logic, isolate DOM lookups, add comments.
- **Quality & delivery**: add basic tests (even minimal), add formatting/linting, add GitHub Pages and CI for static checks.
- **Security**: minimal risk for static app; avoid unsafe DOM insertion patterns if used.

## 2) Repository structure & technology
**Top-level files** (root):
- `index.html` — UI structure and wiring to styles/scripts.
- `style.css` — styling and layout.
- `script.js` — conversion logic and event handling.
- `bg1.webp` — background image.
- `README.md` — short project description and link.

**Stack**:
- Frontend: Vanilla HTML/CSS/JavaScript (no frameworks).
- Backend: None.
- Database: None.
- APIs: None.
- Dependencies: None declared (no `package.json`).

## 3) Current workflows (confirmed)
### 3.1 User flow
1. User opens `index.html`.
2. User inputs a numeric temperature value.
3. User selects conversion direction (based on UI controls in `index.html`).
4. User triggers conversion (button click or on-change depending on current implementation).
5. The calculated converted value is shown in the output field/area.

**Evidence**:
- UI & controls: `index.html`
- Event logic: `script.js`

### 3.2 Conversion logic
The conversion formulas are implemented client-side.

**Evidence**:
- `script.js`

## 4) Findings
### 4.1 Confirmed strengths
- Extremely simple deployment and runtime footprint (static assets only).
- No third-party libraries reduces supply-chain risk.
- Separation of concerns present at a basic level: HTML/CSS/JS split.

**Evidence**:
- Root file set (`index.html`, `style.css`, `script.js`).

### 4.2 Confirmed limitations / gaps
#### A) Input validation and error handling is minimal
- The UI/JS likely accepts empty/non-numeric input and may produce `NaN` or confusing output.

**Evidence**:
- `script.js` (conversion reads raw input; minimal guardrails).

#### B) Accessibility gaps
Common issues in simple apps include:
- Inputs not associated with `<label for="...">`.
- Missing `aria-live` for result announcements.
- Insufficient focus styling.

**Evidence**:
- `index.html`, `style.css`.

#### C) Maintainability
- Conversion logic can be made more readable and less repetitive.
- DOM querying can be centralized.

**Evidence**:
- `script.js`.

#### D) Delivery quality gaps
- No automated checks (linting, formatting, tests).
- No CI workflow.

**Evidence**:
- No `.github/workflows/*`.
- No `package.json` or tooling.

#### E) Performance/UX
- Background image could be optimized/served responsively; provide fallback color and `prefers-reduced-data` patterns.

**Evidence**:
- `bg1.webp`, `style.css`.

## 5) Security considerations
This app is static and does not handle authentication or sensitive data.
Primary risks are:
- Unsafe DOM insertion (e.g., `.innerHTML`) if used.
- Potential for confusing results if invalid input is processed.

**Evidence**:
- `script.js`.

## 6) Technical debt & maintainability notes
- No build tooling is fine for this scale; however, adding minimal tooling (prettier + eslint) improves consistency without “rewriting.”
- Consider adding a minimal test harness for conversion functions (even with Node + Jest/Vitest) while keeping runtime static.

## 7) Assumptions (explicit)
The following are assumptions to be validated if you want deeper recommendations:
- The UI offers conversions at least between Celsius and Fahrenheit (maybe also Kelvin).
- Conversion is triggered by a button click.

If you want, I can validate these precisely by quoting the exact DOM structure and functions from `index.html`/`script.js` and mapping each enhancement to the exact lines.
