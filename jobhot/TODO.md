# JobHot — Project Audit, Migration & Redesign TODO

> **Last re-scan:** 2026-11-28 against the current `jobhot.7z` (React 18 + Vite 6 + Tailwind 4 front end, single-file PHP back end, MariaDB-compatible schema).
> **Fifth pass (same day):** the archive is unchanged since the previous scan (all counts below match; **no open item has been fixed**). This pass finished reading `Dashboard.jsx`, `Employer.jsx`, `Register`, `Header`, `Contact`, the routing guards and the SQL schema, corrected three earlier statements, and added **NEW-42 … NEW-57** (§3e).
> **Sixth pass (same day):** archive still unchanged (same line counts, same 12 `npm audit` findings, no open item fixed). Re-read `routes/*`, `Header`, `Landing`, `Footer`, `Login`, `index.html`, `index.css`, `public/*` and the `JobDetail` effects, and added **NEW-58 … NEW-66** (§3f). One suspected bug ("password-toggle buttons submit the form") was checked and **disproved** — see §3f-B. A redesign direction ("Ember") with tokens and reference frames now exists: §10b and `docs/design/`.
> **Seventh pass (same day):** new archive `jobhot_1.7z` — application code is unchanged, but it now contains `TODO.md` (this file, incl. §A skills and MariaDB), `docs/design/` (Ember pack) and no agent files. **Added:** `AGENTS.md`, `CLAUDE.md`, `scripts/check-agent-skills.sh` (agents now auto-load the rules and a script checks the skills are installed). **Reviewed the Ember design** by rendering all six frames: tokens did not compile (fixed), several visual defects fixed in the frames, Vietnamese rendering of Fraunces verified — see §3g, §10b and `docs/design/direction.md` §13.
> **Eighth pass (same day):** new archive `jobhot-update.zip` contains **only planning, agent and design files** (`TODO.md`, `AGENTS.md`, `CLAUDE.md`, `scripts/check-agent-skills.sh`, `docs/design/`) — **no `src/` or `server/`**, so the application code could not be re-read; 12 spot-checks against the last code archive all still match. This pass audited the agent setup and the Ember pack, verified `tokens.css` and every contrast claim by running them, resolved the unverified `frontend-design` install command, and added **NEW-81 … NEW-90** (§3h).
> **Ninth pass (same day):** no new upload (the last zip had no application code), so this pass ran the **last code archive through tools** instead of re-reading it: ESLint (react + react-hooks + jsx-a11y + `button-has-type`), a baseline `vite build`, `npm audit`, asset inspection, and a read of `UserProfileModal` and the OTP page. Added **NEW-91 … NEW-96** (§3i). The code I have is unchanged; **no open item has been fixed in it**.
> **Tenth pass (same day):** new archive `jobhot-update.zip` — application code (`src/`, `server/`) is unchanged from the archive the 9th pass tested; `AGENTS.md`/`CLAUDE.md`/`scripts/check-agent-skills.sh`/`docs/design/` are unchanged from the 7th/8th pass. This pass **actually ran the project** instead of reading or re-running static tools on it: installed PHP 8.3 + MariaDB 10.11, imported `jobhot.sql`, started the PHP API and queried it live, forged an unsigned admin JWT against it, installed the project's npm deps, added the missing `vite.config.js` and built, installed ESLint with the project's own stack and ran it. Confirmed SEC-01, NEW-42 and NEW-43 live; found a previously-missed **seed-data bug** (NEW-97) and a **charset bug in `jobhot.sql` itself** (NEW-98); corrected the unverified ESLint count (NEW-95) with a real run. Added **NEW-97 … NEW-105** (§3j) and reviewed `AGENTS.md`/`CLAUDE.md` for gaps (§A.5, new; §3j-B).
> **Eleventh pass (same day):** new archive `jobhot_1.7z` contains **no application code** (only `TODO.md`, `AGENTS.md`, `CLAUDE.md`, `scripts/`, `docs/design/`), so this pass **ran the last code archive again** — MariaDB 10.11 + PHP 8.3 + Vite — and probed behaviours nobody had measured: Vietnamese search, list size at scale, expired jobs, registration/profile edge cases, the dev wiring in `AGENTS.md`, dependency drift, and whether `tokens.css` compiles on the project's pinned Tailwind. Result: **NEW-106 … NEW-116** (§3k), a correction to **NEW-97** (the seed defect is in the *middle* of the rows, not the end), live reproductions of **SEC-05** and **BUG-18**, and additions to `AGENTS.md`/`CLAUDE.md`. Application code is unchanged; **no open item has been fixed.**
> **Twelfth pass (same day):** new archive `jobhot-project.zip` (+ standalone `TODO.md`, identical to the zipped one). Application code is **byte-identical** to the last code archive; new since then: `scripts/dev-up.sh`, `fix-seed.py`, `vite.dev.config.js` and the grown agent docs. This pass **installed PHP + MariaDB in the sandbox and probed the running API (~60 requests)** — see §3l: admin writes report success for missing ids and protected admins (NEW-117/118), category errors misreported (NEW-119), trivial passwords accepted (NEW-120), more empty-body 500s (NEW-121), un-cleaned timers (NEW-122), loose id parsing (NEW-123) and **NFC/NFD Vietnamese text breaking search and storage (NEW-124)**; plus features (NEW-125–128), QoL (NEW-129) and practices (NEW-130–132). Added `scripts/bootstrap-container.sh`, `scripts/reset-db.sh`, `scripts/probe_api.py`; `AGENTS.md`/`CLAUDE.md` updated.
> **Decided stack (locked):** back end **PHP → .NET** · front end **JS → TypeScript**, keeping **React + Vite + Tailwind CSS** · database **MariaDB**.
> **Also in scope:** fix bugs & security flaws · cover edge cases · add features · quality-of-life · adopt better practices · **redesign the entire UI**.
> **Every agent working on this repo must follow the skills in §A.** That section is binding, not advice.

**Legend** — Priority: `P0` do immediately · `P1` before any public use · `P2` next · `P3` nice to have.
Tags: `[PHP-hotfix]` only worth patching in PHP if the PHP version stays deployed for more than a few days ·
`[.NET]` implement correctly in the new back end instead of patching PHP · `[verify]` found by reading code, not yet reproduced at runtime ·
`[new]` first found in the 2026-11-28 re-scan.

---

## A. 🤖 Mandatory agent skills & working rules

Every agent (human-supervised or autonomous) touching this repo **must load and follow the skills below before writing code**. If a skill cannot be loaded, **stop and report it** instead of guessing.

### A.1 Skills (install once per machine/project)

Install pattern published on each skill page (installs into `.agents/skills`, and `.claude/skills` for Claude Code):

```bash
npx -y skills add affaan-m/ecc --skill <skill-name> -y
# Claude Code only:  npx -y skills add affaan-m/ecc --skill <skill-name> --agent claude-code
```

| # | Skill | Source | Use it for |
|---|---|---|---|
| 1 | `coding-standards` | https://claudemarketplaces.com/skills/affaan-m/ecc/coding-standards | **Always** — naming, structure, error handling, review bar for both TS and C#. Baseline for every task. |
| 2 | `frontend-patterns` | https://claudemarketplaces.com/skills/affaan-m/ecc/frontend-patterns | Any front-end work: feature folders, state, data fetching, composition. |
| 3 | `react-patterns` | https://claudemarketplaces.com/skills/affaan-m/ecc/react-patterns | Components, hooks, effects, context, forms, error boundaries. |
| 4 | `react-performance` | https://claudemarketplaces.com/skills/affaan-m/ecc/react-performance | Rendering, memoisation, code splitting, lists, bundle size, Web Vitals. |
| 5 | `react-testing` | https://claudemarketplaces.com/skills/affaan-m/ecc/react-testing | Vitest + Testing Library tests for every component/hook change. |
| 6 | `vite-patterns` | https://claudemarketplaces.com/skills/affaan-m/ecc/vite-patterns | `vite.config.ts`, env vars, dev proxy, aliases, build/chunking. |
| 7 | `frontend-design-direction` | https://claudemarketplaces.com/skills/affaan-m/ecc/frontend-design-direction | **Before** any visual work: decide the design direction/brief for the redesign (§10). |
| 8 | `frontend-design` (everything-claude-code) | https://claudemarketplaces.com/skills/affaan-m/everything-claude-code/frontend-design | **Implementing** the redesign: distinctive, intentional UI instead of template defaults. |
| 9 | `dotnet-patterns` | https://claudemarketplaces.com/skills/affaan-m/ecc/dotnet-patterns | All C#/ASP.NET Core code. Page states it covers immutability (records/init-only), explicit nullability, DI, async/await with `CancellationToken`, Options pattern, Result type for expected failures, and bans blocking `.Result`. |
| 10 | `csharp-testing` | https://claudemarketplaces.com/skills/affaan-m/ecc/csharp-testing | xUnit + integration tests for every endpoint/service. |
| 11 | `mysql-patterns` | https://claudemarketplaces.com/skills/affaan-m/ecc/mysql-patterns | Schema, indexes, queries, migrations. **Target DB is MariaDB — see A.3 caveat.** |
| 12 | `agent-architecture-audit` | https://claudemarketplaces.com/skills/affaan-m/ecc/agent-architecture-audit | Reviewing *the agent workflow itself* — see A.3 caveat. |
| 13 | `security-review` | https://claudemarketplaces.com/skills/affaan-m/ecc/security-review | **Any change touching** auth, user input, file uploads, new endpoints, secrets/credentials, sensitive data, third-party integrations, or deployment/infrastructure. Its page describes a checklist for secrets management, input validation, SQL injection, authentication, XSS, CSRF and rate limiting, with FAIL/PASS code pairs (hard-coded secrets, concatenated SQL, tokens in `localStorage`, unsanitised HTML) and httpOnly/Secure/SameSite cookies. It also ships a `cloud-infrastructure-security.md` companion — use it for §12. |

> Install-command note: rows 1–7 and 9–13 use `affaan-m/ecc`; row 8 lives in the `affaan-m/everything-claude-code` repo (`npx -y skills add affaan-m/everything-claude-code --skill frontend-design -y` — verified on the skill's own page in the 8th pass; it installs into `.agents/skills` and, for Claude Code, `.claude/skills`).
> The directory page summaries ("What it does" + start of SKILL.md) of rows 1–7 and 9–13 have now been read; the `frontend-design` page (row 8) was read in the 8th pass and its install command is verified (it covers choosing a design direction first — purpose, audience, tone, one memorable detail, constraints — then building with existing tokens, responsive stability, sparing motion and text-fit checks, and avoiding generic patterns). The directory describes itself as independent and not affiliated with Anthropic (NEW-84). Full `SKILL.md` files were not read — the "Use it for" cells are based on those summaries. **Agents must read the full `SKILL.md` of each skill they apply.**

### A.2 Which skills apply to which task

| Task type | Load these (in this order) |
|---|---|
| Any task | `coding-standards` |
| New/changed React component, hook, page | `react-patterns` → `frontend-patterns` → `react-performance` → `react-testing` |
| Vite/Tailwind/tooling/env/proxy change | `vite-patterns` → `coding-standards` |
| UI redesign — planning a page or the design system | `frontend-design-direction` → `frontend-design` → `frontend-patterns` |
| UI redesign — building it | `frontend-design` → `react-patterns` → `react-performance` → `react-testing` |
| .NET endpoint / service / domain change | `dotnet-patterns` → `coding-standards` → `csharp-testing` |
| DB schema, migration, query, index | `mysql-patterns` (+ A.3 MariaDB rules) → `dotnet-patterns` |
| Changing agent instructions, CI gates, or automation | `agent-architecture-audit` |
| **Auth, sessions, input handling, uploads, new/changed endpoint, secrets, email, third-party API** | `security-review` **in addition to** the stack skills above (run its checklist before opening the PR) |
| Deployment, Docker, CI/CD, hosting, DNS/TLS, backups (§12) | `security-review` (+ its `cloud-infrastructure-security.md`) → `vite-patterns` (front-end build) → `dotnet-patterns` (API host/config) → `mysql-patterns` + MariaDB rule (DB ops) |

### A.3 Caveats & precedence (resolve conflicts this way)

1. **Precedence:** security items in §1–§2 of this file → this file's decisions (stack, MariaDB, TypeScript strict) → `coding-standards` → stack-specific skills. If a skill contradicts a higher item, follow the higher item and write a short ADR in `docs/decisions/`.
2. **`mysql-patterns` vs MariaDB:** the skill is written for MySQL. The project's database is **MariaDB**. Where they differ (JSON column type — an alias of `LONGTEXT` in MariaDB, collation names, `UUID` type availability, optimizer/index hints, version-specific features), **MariaDB's documentation wins** for the version actually deployed. Test migrations against a real MariaDB container, never an assumed MySQL.
3. **`agent-architecture-audit`** targets LLM-agent applications (its description: a diagnostic of a 12-layer agent stack for failure patterns such as wrapper regression, memory pollution and hidden repair loops). JobHot is not an LLM app, so apply it to the **development-agent setup**: any rule an agent must obey (typecheck, tests, security checks, "no secrets in code") must be **enforced in code/CI/hooks, not only written in prose** (see A.4).
4. **Don't dilute the redesign:** `frontend-design-direction` produces the *brief*; `frontend-design` executes it. Don't start pixels without a written direction (§10, step 0).
5. **`security-review` is written for TypeScript/Next.js (with Supabase examples).** Apply its *principles* to JobHot's stack: parameterised queries/EF Core instead of its SQL examples, ASP.NET Core authentication/authorisation/rate-limiting middleware instead of Node snippets, and ignore Supabase Row-Level-Security items (not used here). Its "tokens in `localStorage`" FAIL pattern applies directly to SEC-10. When it conflicts with a more specific rule in §1–§2, the more specific rule wins.

### A.4 Rules every agent follows

- [ ] Work by **item ID** (e.g. `SEC-01`, `BUG-25`, `NEW-03`). One item (or one tightly related group) per branch/PR. Tick the box and add a one-line note (`done in PR #…`) when finished.
- [ ] Read this file's relevant section **and** the matching skills (A.2) before editing; state which skills were applied in the PR description.
- [ ] **Never commit secrets.** No keys, passwords, tokens, connection strings, SMTP credentials — use environment variables / user-secrets, with a committed `.env.example`.
- [ ] **TypeScript:** `strict` on; no `any` without a justified comment; no `@ts-ignore` (use `@ts-expect-error` + reason). **C#:** nullable enabled, warnings-as-errors, `CancellationToken` through async call chains, no `.Result`/`.Wait()`.
- [ ] Every behavioural change ships with a test (`react-testing` / `csharp-testing`); bug fixes ship with a regression test that fails before the fix.
- [ ] Every new endpoint: authenticated/authorised by policy, input validated, paginated if it returns a list, returns ProblemDetails on error, covered by an integration test.
- [ ] Every new/changed UI: keyboard-operable, labelled, visible focus, contrast ≥ 4.5:1, responsive at 360/768/1024/1440, no inline `style={{}}`, Tailwind tokens only.
- [ ] Database changes only via migrations; review the generated SQL; add indexes for new filters/joins; test on MariaDB.
- [ ] **Hard gates (must be enforced by CI/hooks, §7):** `tsc --noEmit`, ESLint (incl. `jsx-a11y`), Prettier check, Vitest, `dotnet build -warnaserror`, `dotnet test`, secret scan, dependency audit. A red gate blocks merge — agents don't bypass or weaken a gate to get green.
- [ ] **Security gate:** any PR touching auth, input handling, uploads, endpoints, secrets, email or infrastructure includes a completed `security-review` checklist in the PR description (each item ticked or marked N/A with a reason). Items found failing are filed as `SEC-xx` in this file, not silently skipped.
- [ ] If instructions in this file conflict with the code, or an item is ambiguous, **stop and ask** rather than inventing behaviour. Record non-trivial decisions as ADRs.
- [ ] Don't touch unrelated files, don't reformat the whole repo in a feature PR (line-ending normalisation is its own PR — BUG-04).

### A.5 State of the repo vs. the rules above (verified in the 10th pass — read before assuming a gate exists)

- [ ] **No gate exists yet.** The archive has no ESLint config, Prettier config, Vitest, CI workflow, pre-commit hook, `.env.example` or `vite.config.js` (`npm ls eslint` is empty; `package.json` has 4 devDependencies, none for quality). A.4's "hard gates" are the *target*. **First PR on the repo = add the gate** (NEW-103), then tick items against it. Until then, run the checks by hand and paste the output in the PR.
- [ ] **The documented seed import is broken** (NEW-97) and charset-unsafe (NEW-98). Until fixed, use: `(echo "SET NAMES utf8mb4;"; cat <fixed jobhot.sql>) | mariadb -uroot --default-character-set=utf8mb4`, then check row counts (`jobs` must be 10, `applications` 6).
- [ ] **Run the stack once before editing** (first session on this repo): MariaDB + `php -S 127.0.0.1:8081 -t server` + `npm run dev`. The PHP build reads DB/SMTP/JWT values from constants in `server/index.php`, connects as `root` with an empty password, and is **never to be exposed to a network** (SEC-01/02/03).
- [ ] **Front end and API are not connected out of the box** (NEW-109): `npm run dev` serves on 5173 but the app calls `/server/index.php` on its own origin and `vite.config.js` is missing *and* git-ignored. Verified fix: a dev proxy (snippet in `AGENTS.md`).
- [ ] `scripts/check-agent-skills.sh` proves skills are *installed*, not that the repo is ready; a green run says nothing about the gate above.
- [ ] Measured baselines to compare against in PRs: build 3.05 s, JS 395.70 kB (115.46 kB gzip), CSS 41.84 kB, ESLint 144 problems (327 with `react/prop-types`), `npm audit` 12 (1 low / 1 moderate / 10 high).

- [ ] **Tooling that now exists (12th pass):** `scripts/bootstrap-container.sh` (install + start php/MariaDB in a bare container), `scripts/reset-db.sh` (scratch DB back to the asserted seed), `scripts/probe_api.py` (real requests, UTF-8-safe output, localhost-only forged-token mode). They support scanning and the cutover contract suite (NEW-132); they are **not** a quality gate.

---

## 0. Scan scope and caveats

**What was done in the 2026-11-28 re-scan**
- Re-extracted the archive and **re-verified the headline findings against the code**: unsigned-JWT acceptance (index.php:65-78, 102-119), committed secrets (index.php:15-27), unfiltered `get-jobs`/`get-job`, role-less employer endpoints, unchecked `apply-job`, the missing `vite.config.js` (git-ignored), the CRA-leftover `.gitignore`, duplicated `API` constants, fake employer CRUD, and the SQL schema.
- Re-counted code metrics (table below) and added the `[new]` findings in §3b.
- **Second pass (same day):** read the whole of `server/index.php` (all 856 lines), the schema/foreign keys, route guards, and the logic parts of `Header`, `Login`, `Register` (role step), `Contact` (submit), `Employer` (data flow) and `Dashboard` (API layer). Result: findings NEW-11 … NEW-30 in §3c, and one correction to SEC-14.
- **Third pass (same day), driven by the new `security-review` skill:** re-checked the code against its checklist (§2b), ran `npm audit` against the lockfile, tested the seeded password hash against a short common-password list, grepped for string-built SQL, HTML sinks, redirects and console logging, and researched deployment options (§12). Result: SEC-23 … SEC-28 and §12.
- **Fourth pass (same day):** read in full `JobCard`, `Hero`, `Sidebar`, `JobList`, `SavedJobsModal`, `AppliedJobsModal`, `LoginModal`, the data/apply logic of `JobDetail`, the OTP flow of `ForgotPassword`, `index.css`, `Footer`, and link/contact data in `Landing`/`About`/`Contact`. Result: NEW-31 … NEW-41 (§3d) and the front-end hosting comparison in §12.6. `Dashboard.jsx` and `Employer.jsx` still only partly reviewed.
- **Eighth pass (same day):** the new zip has no application source, so this pass reviewed what it does contain: `AGENTS.md`, `CLAUDE.md`, `check-agent-skills.sh`, the six Ember frames, `tokens.css`, `direction.md`, and `TODO.md`'s own integrity (177 unique IDs, no duplicates, no dangling references). Result: NEW-81 … NEW-90 (§3h). **Whether the app code has changed since the last archive is unknown.**
- **Ninth pass (same day):** tool-based scan of the last code archive (ESLint, baseline build, `npm audit`, asset sizes) plus `UserProfileModal` and `ForgotPassword`. Result: NEW-91 … NEW-96 (§3i). `npm audit` still reports the same 12 findings (1 low, 1 moderate, 10 high).
- **Tenth pass (same day):** ran the app for real (PHP server + MariaDB) instead of reading/linting it. `npm audit`: **still 12 findings, unchanged.** `vite build`: **confirmed** 3.05 s, `index-*.js` 395.70 kB (115.46 kB gzip), `index-*.css` 41.84 kB, `Logo-*.png` 342.02 kB — matches the 9th pass exactly. ESLint: installed `eslint@9` + the same four plugins named in §A and ran it for real — **327 problems** with `react/recommended`'s `prop-types` rule on, **144** with it off (this project has no PropTypes anywhere, so off is the fair comparison); the earlier unverified "138" was close but is now superseded by this measured number (breakdown in §3j). `favicon.ico`/`Logo.png`: confirmed **byte-for-byte identical** (`md5sum` match, NEW-93). The seed import **only produces 10/14/16 rows** for `users`/`categories` — `jobs`, `applications`, `saved_jobs`, `talent_pool` all import as **0 rows** on a stock MariaDB/Ubuntu setup (NEW-97, NEW-98 — new, not previously found).
- **Eleventh pass (same day):** re-ran the stack and measured instead of re-reading (§3k): `get-jobs` at 200 k rows = 219 MB / 7.2 s; `đ` search gap across 5 collations; seed deadlines all in the past; register/profile mass-assignment and size edge cases; Vite dev proxy verified end to end; `npm outdated`; `tokens.css` on Tailwind 4.2.2.
- Skill pages for §A were fetched; only `dotnet-patterns`, `agent-architecture-audit` and `security-review` were read (partly), the rest are referenced by name/URL.
- **Fifth pass (same day):** re-read all 856 lines of `server/index.php` and the schema; read `Dashboard.jsx` (all tabs, auth/toast shell) and the data flow, job form, candidate list, CV modal and company tab of `Employer.jsx`; read `Register` (steps + submit), `Header`, `Contact` (submit/rating), the three route files, `public/*`, `.htaccess`; re-ran `npm audit --package-lock-only` and a set of targeted greps. **Result:** the headline findings are all still present, three earlier statements needed correcting (§3e-A), and NEW-42 … NEW-57 were added (§3e-B).

**Still not done**
- The app was **not run** (no `vite.config`, no database), so behaviour is inferred from code. Items tagged `[verify]` need a quick manual check.
- Read in full: `server/index.php`, `server/jobhot.sql` (schema, FKs, seed structure), routing/guards, `Login`, `ForgotPassword` flow, `JobCard`, `JobList`, `Hero`, `Sidebar` (filter logic), `UserProfileModal` (save flow), `JobDetail` (data + apply/save). Only partly reviewed (logic parts and targeted searches): `Dashboard.jsx`, `Employer.jsx`, `Register.jsx`, `Header`, `Contact`, modals. Not reviewed beyond a glance: `Landing`, `About`, `Footer`, visual/CSS details.

- **After the fifth pass** `Dashboard.jsx`, `Register`, `Header` and the logic of `Employer.jsx` count as read. Still only skimmed: the markup of the employer job form and talent tab, `Landing`/`About` copy, visual/CSS details. The app has **still not been run**.

**Current snapshot**

| Metric | Value |
|---|---|
| **Re-check (5th pass)** | Identical to the previous scan: `index.php` 856 lines, `Employer.jsx` 861, `Dashboard.jsx` 641, `npm audit` = 12 findings (10 high), 45 `localStorage` refs, 19 `console.*`, 1 `aria-`/`role=`, 13 `const API`. **Nothing from §1–§3d has been fixed yet.** |
| Total source (excl. PHPMailer) | ~6,400 lines · 49 files in archive |
| Front end | 25 `.jsx` (10 pages, 10 Home components, 3 route files, `App`, `main`) — **no TypeScript, no tests, no linter, no CI, no README** |
| Largest files | `Employer.jsx` 861 · `Dashboard.jsx` 641 · `ForgotPassword.jsx` 461 · `Register.jsx` 434 · `JobDetail.jsx` 410 |
| Back end | `server/index.php` 856 lines, **38** `?action=` endpoints in one `if` chain, POST-only check only applies from line 419 on |
| Database | 8 tables (`users`, `otp_tokens`, `categories`, `jobs`, `applications`, `saved_jobs`, `site_ratings`, `talent_pool`); `talent_pool` unused by the API |
| `const API = '/server/index.php'` | declared in **13** files (BUG-05) |
| `localStorage` references | 45 · `console.*` calls: 19 · `alert()`: 2 (Register) · `aria-*`/`role=`: **1** in the whole codebase |
| Inline `style={{…}}` | `Employer.jsx` 175 · `Dashboard.jsx` 143 (rest of app uses Tailwind) |
| HTTP clients | `axios` in Login/Register/ForgotPassword; raw `fetch` everywhere else |

---

## 1. 🚨 P0 — Critical security (fix before anything else)

- [ ] **SEC-01 · Auth is completely bypassable — JWT signature is never verified.** `decodeTokenPayload()` (index.php:65-78) base64-decodes the payload and trusts it. `exp` is also never checked. Anyone can craft `{"id":1,"role":"admin"}`, send it as a Bearer token and use every `admin-*` endpoint, read any user's profile/saved/applied jobs, etc. `[.NET]` (Use `JwtBearer` middleware with signature, issuer, audience, lifetime validation.) `[PHP-hotfix]` verify HMAC with `hash_equals`, check `exp`. **Confirmed live (10th pass):** a hand-built token with header/payload `{id:1, role:"admin"}` and a garbage signature (`not-a-real-signature-at-all`) was accepted by the running API for `admin-get-stats` and `admin-get-users` — full admin read access with zero valid credentials. No longer `[verify]`; this is a live-reproduced P0.
- [ ] **SEC-02 · Anyone can reset any account's password without the OTP.** `verifyPasswordResetToken()` (index.php:102-119) also skips signature verification, so a forged `{"email":"admin@jobhot.vn","type":"password_reset","exp":<future>}` token passes `reset-password`. Includes the admin account. Same fix as SEC-01, plus make reset tokens single-use and stored/hashed server-side.
- [ ] **SEC-03 · Secrets committed in source.** index.php:15-27 contains the Gmail SMTP app password, the JWT secret (`JOBHOT_SECRET_KEY_2026_CHANGE_IN_PROD`) and DB credentials (`root`, empty password). **Rotate the Gmail app password and JWT secret now** (treat them as leaked, including any git history/copies of this archive; see also NEW-07 — the mailbox belongs to an institution), then move all secrets to environment variables / user-secrets.
- [ ] **SEC-04 · Database dump and vendored scripts likely web-accessible.** `server/jobhot.sql` (with admin password hash and 14 seeded accounts) and `server/PHPMailer/get_oauth_token.php` live inside the served `server/` folder. Move SQL/migrations out of the web root; delete unused PHPMailer extras. **5th pass:** `server/.htaccess` contains *only* the `Authorization` pass-through — no `Options -Indexes`, no deny rule for `.sql`/`.md`/`composer.json`, nothing protecting `PHPMailer/` (NEW-47).
- [ ] **SEC-05 · Unpublished/closed jobs are public.** `get-jobs` (index.php:199) and `get-job` (index.php:244) have no `status = 'active'` filter, so `pending` (awaiting moderation) and `closed` jobs are listed and viewable by everyone. **[Reproduced live in the 11th pass: closed job 9 appears in `get-jobs` and is returned by `get-job`.]**
- [ ] **SEC-06 · No brute-force protection.** No rate limiting or lockout on `login`; `verify-otp` has no attempt counter, so a 6-digit OTP (1,000,000 combos, 5-minute window) is brute-forceable. `forgot-password`, `contact`, `send-confirm-email`, `register` can be spammed (email bombing through your Gmail account). Add per-IP + per-account rate limits, OTP attempt cap (e.g. 5), exponential back-off. `[.NET]` use built-in `RateLimiter` middleware.
- [ ] **SEC-07 · Open mail relay endpoint.** `send-confirm-email` (index.php:622-636) is unauthenticated and sends a branded email to any address with any display name. Not used by the front end — **delete it**.
- [ ] **SEC-08 · Missing role checks.** `get-employer-profile` / `update-employer-profile` (index.php:367, 424) work for *any* logged-in user (a job seeker can overwrite `company`, `website`, etc.). `apply-job` works for employers/admins. Enforce role per endpoint (`[Authorize(Roles = …)]`).
- [ ] **SEC-09 · Suspended/deleted users keep access for up to 7 days.** Status is only checked at login; tokens (7-day lifetime) are never re-validated against the DB, and role changes don't take effect until expiry. Use short-lived access tokens (≈15 min) + refresh tokens that are checked against user status, and add a `token_version`/revocation list. **Correction (5th pass):** because `exp` is never checked (SEC-01), PHP-issued tokens do **not** expire after 7 days — they are valid forever, and logging out only deletes the browser copy (NEW-42).
- [ ] **SEC-10 · Token + PII in `localStorage`.** Token, role, name, email, **avatar (base64 up to ~2.8 MB)** are stored in `localStorage` → readable by any XSS, can hit the ~5 MB quota. Prefer httpOnly + Secure + SameSite cookies (with anti-forgery) or in-memory access token + httpOnly refresh cookie. Role/identity should come from `/api/me`, not from editable local storage.

---

## 2. Other security flaws (P1)

- [ ] **SEC-11 · Unvalidated external links.** `JobDetail.jsx:349` renders `job.companyInfo.website` straight into `href`; React does not block `javascript:` URLs. Validate/normalise to `http(s)` on save *and* on render. Also `update-employer-profile` stores `website` with no validation.
- [ ] **SEC-12 · Avatar/CV uploads are unchecked base64 in JSON.** Only string length is checked (index.php:489, 712, 738); no MIME sniffing, magic-byte check, image re-encode, or malware scan. CV is stored as `LONGTEXT` base64 in the `users` row. Move to real file upload (`multipart/form-data`) → object storage / disk, validate type + size, store only metadata + path, serve via authorised endpoint.
- [ ] **SEC-13 · Error handling leaks/hides.** `error_reporting(0)` hides all errors while `getDatabaseConnection()` echoes `Database error: <PDO message>` to the client (index.php:49), leaking host/db details. Many `PDOException`s are uncaught (duplicate email on `update-employer-profile`, enum violations in `admin-update-user`, FK failures in `save-job`) and surface as empty 500s. Use global exception middleware returning RFC 7807 ProblemDetails; log details server-side only.
- [ ] **SEC-14 · User enumeration.** `register` returns `409 Email này đã được sử dụng` (index.php:486). `forgot-password` returns a generic message for unknown emails but is still enumerable by timing and status code (NEW-11) — fix that; add email verification on registration so enumeration is less useful.
- [ ] **SEC-15 · OTP stored in plaintext**, never purged. Hash it (HMAC), purge expired rows via a scheduled job, add an index on `(email, used, expires_at)`.
- [ ] **SEC-16 · Password reset doesn't invalidate sessions** and there is no "change password" for logged-in users, no "log out everywhere".
- [ ] **SEC-17 · Hand-rolled JWT is non-standard.** Uses plain base64 (not base64url) and fixed HS256 with the shared secret in code. Use a vetted library (`Microsoft.IdentityModel`), rotate keys, set `iss`/`aud`.
- [ ] **SEC-18 · CORS & headers.** CORS is hard-coded to `http://localhost:3000` with credentials (Vite's default is 5173; works only through a proxy). No CSP, `X-Content-Type-Options`, `Referrer-Policy`, `Permissions-Policy`, HSTS. Configure a named CORS policy per environment and add security headers.
- [ ] **SEC-19 · Admin power without guardrails.** `admin-update-user` (index.php:761) accepts any `role`/`status`/`email` values unvalidated (can promote to `admin`, create duplicate emails → 500). `admin-update-job` accepts arbitrary `status`. No audit log of admin actions. Validate against enums, forbid self-demotion/self-suspension, write an audit trail.
- [ ] **SEC-20 · Privacy / compliance.** `site_ratings` stores raw IPs; CVs and phone/DOB/address are stored with no consent text, retention policy, export or delete-my-data flow. Check current Vietnamese personal-data requirements (Decree 13/2023 and the newer Personal Data Protection Law) and add privacy policy + consent + deletion.
- [ ] **SEC-21 · Seeded accounts.** 14 seeded users incl. `admin@jobhot.vn` ship in the SQL dump. **Verified: all 14 seeded users — including the admin — share one identical bcrypt hash (SEC-23).** Make sure test accounts/hashes never reach production; create the first admin through a one-time CLI/seed command with a generated password.
- [ ] **SEC-22 · Dependency hygiene.** Set up Dependabot/Renovate + `npm audit` / `dotnet list package --vulnerable`; PHPMailer is vendored by copy (v7.0.2) rather than managed — moot after the .NET migration (use MailKit). **Verified by `npm audit` (SEC-24): 12 known vulnerabilities today.**

---

## 2b. 🔐 `security-review` checklist audit — current state (2026-11-28)

Each area of the `security-review` skill checked against the code. **FAIL** = must be fixed before any public deployment.

| Checklist area | Status | Evidence | Tracked as |
|---|---|---|---|
| Secrets management | **FAIL** | SMTP password, JWT secret, DB credentials in `index.php:15-27`; archive has no `.git`, so history could not be checked | SEC-03, SEC-26, NEW-07 |
| Input validation | **FAIL** | Only presence/`filter_var` checks; no length/type/enum validation; arrays accepted in admin updates | NEW-14, SEC-19 |
| SQL injection | **PASS (with caveats)** | Every query uses prepared statements; the dynamic `UPDATE … SET` and `WHERE` fragments are built from hard-coded column whitelists or constant strings. Caveats: `LIKE` wildcards (`%`, `_`) in search aren't escaped; column-name whitelists must not be loosened | BUG-41 |
| Authentication | **FAIL** | Token signature never verified; no `exp` check; reset token forgeable and replayable; no lockout | SEC-01, SEC-02, SEC-06, SEC-09, NEW-12 |
| Authorisation | **FAIL** | Role read from the unsigned token; employer endpoints open to every user; no ownership checks (they don't exist yet) | SEC-01, SEC-08 |
| XSS | **Mostly PASS** | No `dangerouslySetInnerHTML`/`innerHTML`/`eval` anywhere in `src/`; React escapes output; email HTML escapes the name. Gaps: `javascript:` in company `website` links, unvalidated avatar/logo values, no CSP | SEC-11, SEC-12, SEC-18 |
| CSRF | **N/A today** | Token travels in an `Authorization` header, not a cookie. **Becomes mandatory** the moment tokens move to httpOnly cookies (SEC-10) — add anti-forgery + SameSite then | SEC-10 |
| Rate limiting | **FAIL** | None on login, OTP, register, contact, rating, search | SEC-06 |
| Sensitive data exposure | **FAIL** | PII inside the JWT; `SELECT j.*` leaks internal columns; raw exception text returned; full API responses `console.log`ged in `Sidebar` | NEW-02, NEW-03, SEC-13, NEW-19, SEC-25 |
| Token/session storage | **FAIL** | Token, identity and base64 avatar in `localStorage` (the skill's own FAIL example) | SEC-10 |
| File uploads | **FAIL** | Base64-in-JSON, no MIME/magic-byte validation, stored as `LONGTEXT`; (CVs are stored but never served — design the download path safely from the start, SEC-28) | SEC-12, NEW-15, SEC-28 |
| Security headers / CORS | **FAIL** | No CSP/HSTS/nosniff/Referrer-Policy; hard-coded `localhost:3000` origin | SEC-18, SEC-27 |
| Dependencies | **FAIL** | `npm audit`: 12 vulnerabilities (10 high) incl. direct deps | SEC-24, SEC-22 |
| Logging & error handling | **FAIL** | `error_reporting(0)`, empty `catch` blocks, no audit log, no server-side logging | SEC-13, SEC-19 |
| Third-party integrations (SMTP) | **Partial** | STARTTLS used; sender account is an institutional mailbox with a leaked password; silent fallback to PHP `mail()` | SEC-03, NEW-07, NEW-24 |
| Payments | **N/A** | No payment flow yet — apply the skill when "featured listings" (§5) is built | §5 |

**New items from this audit**

- [ ] **SEC-23 · All seeded accounts share one password.** The 14 `INSERT`ed users (admin included) carry the same bcrypt hash (`$2y$12$t8fGvc1…`). Compromising or guessing any test login therefore compromises the admin login too. 31 common passwords were tried against it and none matched — that is *not* proof of strength, only that it isn't trivially guessable. Remove seeded users from anything deployed; generate the first admin password at deploy time (§12 DEP-06). `P0`
- [ ] **SEC-24 · Vulnerable dependencies (verified via `npm audit --package-lock-only`).** 12 findings: 10 high, 1 moderate, 1 low. **Direct:** `axios` 1.15.0, `react-router-dom` 7.14.1 (via `react-router`), `vite` 6.4.2 (dev-server issues: cross-origin script execution, `server.fs` bypasses). **Transitive:** `follow-redirects`, `form-data`, `nanoid`, `postcss`, `browserslist`, `source-map-js`, `@babel/core`. npm reports a fix for every one (`npm audit fix`). Do it now, run the build, commit the lockfile, then add Dependabot + an audit gate in CI (§7). Also check the vendored PHPMailer 7.0.2 against its latest release while PHP is still in use. `P1`
- [ ] **SEC-25 · Production `console.log` of API data.** `Sidebar.jsx` logs the full filter response and the job list; 19 `console.*` calls in total. Drop them in production builds (`esbuild.drop: ['console','debugger']` in `vite.config.ts`) and use a logger wrapper. `P3`
- [ ] **SEC-26 · Git history unchecked.** The archive contains no `.git`. If the project was ever pushed, assume the secrets in `index.php` are in history: rotate them, then scan with gitleaks/trufflehog and, if needed, rewrite history. Add secret scanning to CI and a pre-commit hook. `P0`
- [ ] **SEC-27 · CORS and cookie policy must become configuration.** The origin is hard-coded (`http://localhost:3000`) alongside `Allow-Credentials: true`. In .NET define named CORS policies per environment; prefer the **same-origin** deployment in §12 (front end and `/api` behind one domain) so CORS is not needed in production at all. `P1`
- [ ] **SEC-28 · Design CV/avatar delivery safely (it doesn't exist yet).** When employer CV download is built: authorise per application owner, stream with `Content-Disposition: attachment`, `X-Content-Type-Options: nosniff`, a fixed server-chosen content type, random storage names, size limits, optional AV scan; never serve user uploads from the same origin as the app without those headers. Also add `Cache-Control: no-store` to authenticated JSON (profile, saved, applied) — none of the current responses set it. `P2`

---

## 3. 🐞 Bugs & things that need fixing

### Project / build
- [ ] **BUG-01 · `vite.config.js` is missing and listed in `.gitignore`** (last line). The app calls `'/server/index.php'` in ~10 files, which only works through a dev proxy that isn't in the repo. Un-ignore the file, commit it (as `vite.config.ts` later), and move the base URL to `import.meta.env.VITE_API_URL`. `P1`
- [ ] **BUG-02 · `.gitignore` is a Create-React-App leftover.** It ignores `/build` but Vite outputs `/dist`; it does not ignore `.env`, `.env.local` is only partly covered, no `server/config.*`. `P1`
- [ ] **BUG-03 · CRA leftovers:** `public/index.html` (unused by Vite, says "React App"), `public/manifest.json` references missing `logo192.png`/`logo512.png`, `package.json` name is `aptech-project`, root `index.html` has no meta description/OG tags/theme-color. `P2` **Verified (9th pass):** a 3-line config with `react()` + `tailwindcss()` builds the project in ~3 s — nothing else blocks the build (NEW-94).
- [ ] **BUG-04 · Mixed line endings (CRLF/LF)** across files. Add `.editorconfig` + `.gitattributes` (`* text=auto eol=lf`). `P2`
- [ ] **BUG-05 · `API` constant duplicated in 13 files; `fetch` and `axios` both used;** responses unwrapped defensively with `data.data?.jobs ?? data.jobs`. Create one API client (see §8). `P1`

### Job browsing & cards
- [ ] **BUG-06 · "Còn N ngày" chip is blank and the "urgent" banner never shows.** `JobCard` reads `job.daysLeft` but `get-jobs` never returns it (only `get-saved-jobs` computes it, index.php:338). Compute from `deadline` in one place. `[verify]` `P1`
- [ ] **BUG-07 · Saved hearts can show wrong state.** `JobCard` does `useState(initialSaved)`, which ignores later prop changes; `JobList` loads `savedIds` asynchronously, so cards that mounted before the response keep the empty heart. Also the toggle is optimistic with no `res.ok`/`success` check, so a 401/500 still flips the heart. `[verify]` `P1`
- [ ] **BUG-08 · Broken link `/jobs/featured`** (`JobList.jsx`, "Việc làm hấp dẫn → Xem tất cả") matches `/jobs/:id` with `id="featured"`, → 400 → "Job not found" → redirect. Also these "Xem tất cả" links use `<a href>` (full page reload) instead of `<Link>`. `P1`
- [ ] **BUG-09 · "Featured" section duplicates the first 3 cards** of the list right above it; the main list renders *all* jobs with no limit/pagination. `P2`
- [ ] **BUG-10 · Filters don't combine and can race.** Keyword/location (Hero), work type/level/location (Sidebar) and category (grid) each call the API independently and replace the result list; picking a category drops sidebar filters and vice-versa. Slow earlier responses can overwrite newer ones (no abort/stale guard). Keep filter state in one place (URL query params) and fetch with TanStack Query. `P1`
- [ ] **BUG-11 · Hero "hot keywords" only fill the input**, they don't search (`handleHotKeyword`). `P3`
- [ ] **BUG-12 · Filter values don't match creatable values.** Sidebar offers `Seasonal`/`Intern`; employer form creates `Thực tập`; seed data appears to contain only `Full-time` `[verify]`. Make work type / level / location **server-defined enums** (lookup endpoint) used by every form and filter. `P1`
- [ ] **BUG-13 · Duplicate categories in seed** (`Công nghệ thông tin` vs `IT & Software`, `Marketing / PR` vs `Marketing`, `Tài chính / Kế toán` vs `Finance`, `Y tế` vs `Healthcare`, plus `Government`). The employer form and Register use *hard-coded* category/industry lists that differ from DB names (e.g. `Kế toán / Kiểm toán` doesn't exist in DB). Filtering by **name** (`c.name = ?`) breaks on rename. Use `category_id`, dedupe seed, serve lists from the API. `P1`
- [ ] **BUG-14 · "Personalised" list is exclusive, not ranked.** `get-jobs-by-industry` returns *only* jobs whose category name exactly equals `users.industry` (free text). Users with a non-matching industry get everything; others get a narrow list with no way to see the rest on that page. Rank instead of filter. `P2`
- [ ] **BUG-15 · Guests can't browse jobs.** `/jobs` is `PrivateRoute allowedRoles={['user']}`, yet `JobList`/`JobCard` contain guest code paths (login modal). Public listings are essential for SEO/conversion; make `/jobs` public and gate only apply/save. `P1`
- [ ] **BUG-16 · Days-left is computed three different ways:** PHP floors (`(int)(diff/86400)`), `JobDetail` uses `Math.ceil`, `Employer` uses `Math.ceil` with different parsing. Date-only deadlines are parsed as UTC midnight client-side and server-local midnight server-side, so the last valid day can show `0` / off-by-one. Define "deadline = end of day in Asia/Ho_Chi_Minh" once. `P2`

### Applying / profile
- [ ] **BUG-17 · Apply does nothing silently when logged out** (`JobDetail.handleApply`/`handleSave`: `if (!token) return;`). Show login prompt and return to the job afterwards. `P1`
- [ ] **BUG-18 · `apply-job` ignores job state.** Doesn't check `status = 'active'`, deadline, or that the user is a job seeker; doesn't require a CV; `jobs.applicants` is never incremented (admin job list shows a stale number). Unique-key race returns an uncaught 500. `P1` **[Reproduced live in the 11th pass with a forged user token: applying to closed job 9 and expired job 3 both returned 200; `jobs.applicants` stayed 22 / 0.]**
- [ ] **BUG-19 · Profile form overwrites real data with defaults.** `UserProfileModal` pre-fills `gender: 'Nam'`, `industry: 'Công nghệ thông tin'`, `experience: 'Không yêu cầu'` and a placeholder email `user@email.com` when fields are empty / load fails — saving then persists those fake values. Start empty, show placeholders only. `P1` **See NEW-92:** this can also overwrite the *account email*.
- [ ] **BUG-20 · Profile fields that go nowhere:** `education` is loaded but never saved (index.php:722-733); `jobType` is sent but ignored; avatar can't be changed from the profile modal (payload never includes it). `P2`
- [ ] **BUG-21 · `window.location.reload()` after profile save** is a workaround for there being no shared auth state; `Header` reads `localStorage` on every render. Introduce `AuthContext` + `/api/me`. `P2`
- [ ] **BUG-22 · Email can be changed with no verification** (profile and employer profile). Require re-auth + confirmation link. `update-employer-profile` also lacks the duplicate-email check that `update-profile` has → uncaught 500. `P1`
- [ ] **BUG-23 · Login validation mismatch:** client says min 6 chars, register/reset require 8; "Remember me" only controls the landing redirect — the token is persisted in `localStorage` either way, so un-ticked users stay logged in for 7 days. `P2`
- [ ] **BUG-24 · Password rules weak and inconsistent:** strength meter exists in Register only; server only checks length ≥ 8 (and no max → bcrypt 72-byte truncation). Reuse one rule set client + server; check against breached-password list. `P2`

### Employer area (largely fake)
- [ ] **BUG-25 · Employer job create/edit/delete/close is local state only.** `JobFormModal` fakes a 900 ms delay and builds `id: "JP" + Date.now()`; `handleDelete`/`handleToggleStatus` only call `setJobs`. **Nothing is persisted; refresh loses it.** There is no backend endpoint for employer job CRUD (and no `pending` flow, though the admin UI expects one). `P0 for the product` See NEW-49 — the employer UI also reads the wrong field names from API jobs.
- [ ] **BUG-26 · Employer sees every company's jobs.** It calls public `get-jobs` with no `employer_id` filter. `P1`
- [ ] **BUG-27 · "Candidates" tab is wrong data.** It calls `get-applied-jobs`, which returns the *logged-in user's own applications* — not applicants to the employer's jobs. The UI expects `name`, `skills`, `position`, `appliedJob`, which that endpoint doesn't return → `candidate.skills.slice` would throw if the list is non-empty. Status changes (`updateStatus`) are local-only. Need `GET /employer/jobs/{id}/applications` + `PATCH …/status` + CV download. `P0 for the product` See NEW-51 for the CV modal.
- [ ] **BUG-28 · "Tìm ứng viên" (talent search) can never show results.** `results` starts as `[]` and the search filters `results` *by itself*; there's no fetch. `talent_pool` table exists but has no endpoint. Either build it on real, consenting candidate profiles or remove the tab. `P1`
- [ ] **BUG-29 · Hard-coded `CATEGORIES`, `LOCATIONS`, `JOB_TYPES`, `EXPERIENCES`** in `Employer.jsx` diverge from DB (see BUG-12/13). `P1`

### Admin area
- [ ] **BUG-30 · No auth-failure handling.** `Dashboard.jsx` `apiFetch(...).then(...)` has no `.catch`, no 401/403 handling; an expired token leaves a blank/empty dashboard instead of redirecting to login. The `apiFetch` fallback `text.indexOf('{')` hack suggests the PHP responses sometimes have stray output before the JSON (warnings, BOM, whitespace) — find and remove the source. `P1` See NEW-48 for the exact admin-tab failure modes (infinite spinner, stuck `saving`).
- [ ] **BUG-31 · Dead / duplicate endpoints:** `approve-job`, `delete-job` (duplicates of `admin-update-job` / `admin-delete-job`), `get-users`, `get-employers`, `send-confirm-email` are never called. Drop them. `P2`
- [ ] **BUG-32 · Admin stats inconsistent:** `categoryStats` counts jobs of all statuses; public `get-categories` counts only active; `get-stats` "companies" = `COUNT(DISTINCT company)` across all statuses (including pending/closed). `P3`
- [ ] **BUG-33 · No pagination/sorting/search server-side** for admin users/jobs lists; filtering happens in the browser over the full list. `P2`

### Misc
- [ ] **BUG-34 · Landing/About show hard-coded fake stats** ("40,000+ việc làm", "15,000+ công ty", "2 triệu+ ứng viên", "5 năm") while `Hero` fetches real ones. Use real numbers or remove. `P1`
- [ ] **BUG-35 · `contact` always reports success** even when mail sending fails (exception swallowed, index.php:595-600) and the message is **not stored**, so it is lost. Persist messages in DB, send mail via a queue, show real status. `P1`
- [ ] **BUG-36 · `submit-rating` has no dedupe/limit and ratings are never shown** anywhere. `P3`
- [ ] **BUG-37 · Mixed languages in messages:** some API messages are unaccented Vietnamese (`Ban can dang nhap`, `Chi ho tro POST`), `JobDetail` shows English (`Job not found`, `Failed to load job details`). Introduce i18n (see §6). `P3`
- [ ] **BUG-38 · Registration welcome email is sent synchronously** in the request (adds seconds of latency, failures ignored). Use a background queue. `P2`
- [ ] **BUG-39 · Wildcard route redirects every unknown URL to `/`** → no real 404 page, and masks routing bugs like BUG-08. `P2`
- [ ] **BUG-40 · `register` stores arbitrary `industry`/`company` text for any role**, employers are self-approved with no company verification. `P2`
- [ ] **BUG-41 · No indexes beyond PKs/FKs/uniques** for common queries: `jobs(status, created_at)`, `jobs(category_id, status)`, `users(role)`, `applications(user_id)`, `otp_tokens(email, used, expires_at)`; keyword search is `LIKE '%…%'` (full scan, and `%`/`_` in user input aren't escaped). `P2`
- [ ] **BUG-42 · `SELECT *` on login pulls `cv_data` (LONGTEXT, up to ~14 MB) and `avatar`** just to check a password. Select only needed columns / move blobs out of `users`. `P1`
- [ ] **BUG-43 · SQL file has redundant `ALTER TABLE … ADD COLUMN IF NOT EXISTS`** for columns already in `CREATE TABLE`; no migration system. Replace with EF Core migrations (§9). Note the `IF NOT EXISTS` form is MariaDB-only syntax — see NEW-04. `P3`

---

## 3b. 🆕 New findings from the 2026-11-28 re-scan

- [ ] **NEW-01 · Login leaks which emails exist via response time.** `login` (index.php:446-455) evaluates `!$user || !password_verify(...)`: for unknown emails `password_verify` is skipped, so the response is measurably faster. Always run a hash verification (against a dummy hash) and return one generic message. `[.NET]` handled by Identity's sign-in manager. `P2`
- [ ] **NEW-02 · JWT payload carries PII.** `login` puts `email` and `name` in the (only base64-encoded) token payload (index.php:455). Anything that logs or copies a token leaks them. Keep claims minimal (`sub`, `role`, `jti`, `exp`) and fetch the profile from `/api/v1/me`. `P2`
- [ ] **NEW-03 · `get-jobs` / `get-job` use `SELECT j.*`.** Every column of `jobs` — including `employer_id` (internal user id), `applicants` and all `company_*` fields — is exposed to anonymous callers. Return an explicit public DTO. `P1`
- [ ] **NEW-04 · The database is already MariaDB-flavoured — make it official.** `server/jobhot.sql` uses `ALTER TABLE … ADD COLUMN IF NOT EXISTS`, which MySQL doesn't support (MariaDB does), and `getDatabaseConnection()` hard-codes the XAMPP socket path `/opt/lampp/var/mysql/mysql.sock`. Remove the environment-specific path (use config), and design the .NET schema/migrations for **MariaDB** from day one (§9). `P2`
- [ ] **NEW-05 · `admin-update-user` has no uniqueness or enum validation.** Duplicate `email` or an invalid `role`/`status` value reaches the DB and returns an empty 500; the `role != 'admin'` clause also means an existing admin can never be demoted/suspended through the UI by design — decide that intentionally, and add an audit trail. (Extends SEC-19.) `P1`
- [ ] **NEW-06 · `.gitignore` is CRLF-terminated.** The file's lines end in `\r\n`. Depending on Git version/platform, the `\r` can become part of each pattern, silently breaking the ignore rules (`node_modules`, `.env.local`, …). `[verify]` with `git check-ignore -v node_modules`; re-save with LF and add `.gitattributes` (BUG-04). `P1`
- [ ] **NEW-07 · The SMTP account in source is an institutional mailbox** (`…@aptechlearning.edu.vn`). Besides rotating the app password (SEC-03), tell the mailbox owner/institution it was exposed, and don't reuse it for the new service — create a dedicated sender (transactional email provider or a domain mailbox with SPF/DKIM/DMARC). `P0`
- [ ] **NEW-08 · `contact` endpoint has no length limits, captcha or storage.** An attacker can post megabyte-sized bodies and mail them to the admin. Cap field lengths (name ≤ 100, message ≤ 5,000), add rate limit + bot protection, persist to a `contact_messages` table (extends BUG-35). `P1`
- [ ] **NEW-09 · Password hashes are never upgraded.** `password_hash(…, PASSWORD_DEFAULT)` is fine today, but `login` never calls `password_needs_rehash`. During the .NET import (§9 step 4) plan hash upgrade-on-login (`$2y$` bcrypt → Identity hasher) so legacy hashes disappear over time. `P3`
- [ ] **NEW-10 · Routing:** `/jobs/:id` is public but `/jobs` (list) is private (BUG-15) — the same data has two different access rules. Define one rule set (public read, authenticated write) and encode it in a route manifest typed in TS. `P1`

---

## 3c. 🆕 Second-pass findings (full read of `index.php`, 2026-11-28)

**Security**
- [ ] **NEW-11 · `forgot-password` is an account-enumeration and DoS oracle** (corrects SEC-14). Unknown email → instant generic 200; known email → real SMTP round-trip (seconds) and a **500** if mail fails. Timing *and* status code reveal who has an account. The SMTP call also runs **inside an open DB transaction** (index.php:515-525), holding locks/connections while waiting on Gmail. Return the same response and timing for every email; enqueue the mail after commit. `[.NET]` `P1`
- [ ] **NEW-12 · Password-reset token is replayable.** `verify-otp` returns a stateless 30-minute token; `reset-password` never records it as used, so the same token can reset the password repeatedly in that window (extends SEC-02). Store a hashed single-use reset record and invalidate it on use. `P1`
- [ ] **NEW-13 · `update-employer-profile` can blank the account email and wipe the profile.** Email is only *validated* if non-empty (index.php:435), then written unconditionally (`email = ?`) — an empty value sets the login email to `''`. All other fields are overwritten the same way (full-replace semantics, no partial update), and there is no duplicate-email check. `[verify]` against what `Employer.jsx` actually sends. `P1`
- [ ] **NEW-14 · No server-side length/format validation on most inputs.** `dob` (free string into a `DATE`), `phone` (`VARCHAR(20)`), `gender`, `address`, `skills`, `bio`, rating `comment`, contact `message`, category `icon` (`VARCHAR(10)`), `salary` … Depending on SQL mode this is a 500 or **silent truncation**. `admin-update-user/job` also pass `$body[$col]` straight to PDO, so an array/object value breaks the query. Validate every DTO (type, length, format, enum). `[.NET]` `P1`
- [ ] **NEW-15 · Upload limits disagree across 4 layers.** CV: client 5 MB, server accepts up to 14,000,000 base64 chars (~10 MB), PHP's default `post_max_size`/`upload_max_filesize` and MariaDB's `max_allowed_packet` can reject earlier — and with `error_reporting(0)` the user just sees a generic failure. Avatar: client 2 MB, server 2.8M chars and then **silently discards** the avatar (BUG/edge in §4). Define one limit, enforce it at the proxy, API and UI, and return a clear 413/400. `P1` **Correction (5th pass):** the avatar half of this is not reachable from the UI — `Register.jsx` (lines ~123-137) downsizes every avatar to ≤400 px JPEG on a canvas before sending, so the 2.8M-char server drop only triggers for direct API calls. The CV half (client 5 MB vs server ~10 MB vs PHP/MariaDB limits) still stands. Real avatar problems are in NEW-54.
- [ ] **NEW-16 · Deleting an employer leaves orphaned live jobs.** `jobs.employer_id` is `ON DELETE SET NULL`, so `admin-delete-user` leaves that employer's postings active with no owner, while their applicants' history cascades away. Decide a policy: soft-delete users, close or reassign jobs, block deletion while jobs/applications exist, run it in one transaction, write an audit log entry. `P1`
- [ ] **NEW-17 · `save-job` uses `INSERT IGNORE`.** That also downgrades FK and data errors to warnings, so saving a **non-existent** job id still reports "Đã lưu việc làm". Check the job exists/is active and use a normal insert with unique-violation handling. `P2`
- [ ] **NEW-18 · Stale identity claims.** Name/email/role are baked into the token at login; `update-profile` and `update-employer-profile` change them in the DB but not in the token or `localStorage` copy (see BUG-21). Re-read identity from `/me`. `P2`
- [ ] **NEW-19 · `get-categories` leaks exception text and fakes data.** The `catch` returns `$e->getMessage()` to the client (extends SEC-13), and an empty table is replaced by four hard-coded categories with `count: 0`, hiding a broken/empty database. `P2`

**Back end / data**
- [ ] **NEW-20 · Applications don't snapshot the CV.** The CV lives on the `users` row and is overwritten on every profile save; an employer reviewing an application later sees a *different* file than the one submitted (or none after deletion). Store an immutable per-application file reference (+ optional cover letter). `[.NET]` `P2`
- [ ] **NEW-21 · `admin-delete-category` is two statements without a transaction;** jobs silently become uncategorised and drop out of every category filter. Wrap in a transaction, block deletion of in-use categories, or require a replacement category. `P3`
- [ ] **NEW-22 · `get-stats` runs three `COUNT`s (one `COUNT(DISTINCT company)`) on every landing/hero load, uncached.** Cache for ~60 s; index `jobs(status)` and `jobs(company)`. `P3`
- [ ] **NEW-23 · Rating endpoint:** `ip` is `REMOTE_ADDR` (the proxy's address once deployed behind one — use trusted forwarded headers or drop the IP), no dedupe, unlimited `comment`, and the Contact page **never sends the comment** it collects (only `rating`). `P3`
- [ ] **NEW-24 · Welcome/OTP mail details:** the link `https://jobhot.vn/login` is hard-coded (use a configured `AppBaseUrl`); if PHPMailer is missing the code silently falls back to unauthenticated PHP `mail()`; HTML is built by string concatenation (use templates with encoded model values). `P3`

**Front end**
- [ ] **NEW-25 · Register sends `role: 'job_seeker'` but the API only knows `'user'`.** It works only because the server silently coerces any unknown value to `user` (index.php:473-474). Share one `Role` union type + constants between client and API contract (§8). `P2`
- [ ] **NEW-26 · One null row can white-screen the employer dashboard.** `job.description.slice(...)` (`description` is nullable in the schema), `candidate.skills.slice/map` (field never returned — BUG-27) and `getInitials(name)` on an undefined name all throw during render, and there is no `ErrorBoundary`. `[verify]` `P1`
- [ ] **NEW-27 · Contact form always says "sent".** `fetch` result is ignored (no `res.ok`/`success` check), so server errors, rate limits and network failures all look like success (extends BUG-35). `P1` **5th pass, more precisely:** `Contact.jsx:57-60` has `catch { setSent(true) }`, so even a thrown network/CORS error shows "sent"; `submit-rating` swallows errors with an empty `catch` as well.
- [ ] **NEW-28 · `JobDetail` navigation edge cases.** Any load failure — including a transient network blip — redirects to `/` after 2 s; the "back" button is `navigate(-1)`, which leaves the site entirely for shared links and new tabs; scroll-to-top is done by hand on related-job clicks instead of at router level. Provide retry UI, back-with-fallback, and a `ScrollRestoration`/`useEffect` on pathname. `P2`
- [ ] **NEW-29 · Login stores the typed email, untrimmed,** instead of the server's canonical value, so the `localStorage` identity can differ from the account (case/whitespace). Take everything from the response/`/me`. `P3`
- [ ] **NEW-30 · Avatar (up to ~2.8 MB base64) lives in `localStorage` and is read synchronously on every `Header` render;** `Header` also mounts all three modals eagerly. Serve avatars by URL and lazy-load the modals. `P3`

---

## 3d. 🆕 Fourth-pass findings (home/search/job-detail flow, 2026-11-28)

**Bugs & edge cases**
- [ ] **NEW-31 · Deleting a job silently deletes every application to it.** `applications.job_id` is `ON DELETE CASCADE`, so `admin-delete-job` (and the future employer delete) erases applicants' history; the job just vanishes from "Đã ứng tuyển". Use soft-delete/archive, keep applications, and tell applicants the job closed. `P1`
- [ ] **NEW-32 · Timestamps are timezone-less strings.** `applied_at`/`created_at` are plain `DATETIME` values returned as `"YYYY-MM-DD HH:MM:SS"`; `AppliedJobsModal` does `new Date(job.applied_at)`, which some browsers (notably Safari/iOS) parse as *Invalid Date*, and others read in the viewer's timezone although the server stored its own local time (while OTP expiry uses UTC). `[verify]` in Safari. Store UTC, send ISO-8601 with `Z`, format with `Intl` in `Asia/Ho_Chi_Minh` (extends BUG-16). `P2`
- [ ] **NEW-33 · An expired/invalid token leaves the home list silently empty.** `JobList` calls `get-jobs-by-industry` with the stored token; on 401 `data.success` is false, the list stays empty, no message, no logout, while categories still load. After the 7-day token expires the user sees a blank page until they manually log out. Handle 401 in one place: clear session, toast, redirect to login with a return URL. `P1` **Correction (5th pass):** this blank-home scenario **cannot happen on the current PHP build** (tokens never expire, NEW-42; a deleted user just gets all active jobs). It will appear once real expiry exists in the .NET API, so keep the item but treat it as a *migration* requirement.
- [ ] **NEW-34 · Failures are shown as "no results".** `Sidebar` calls `onFilter([])` on any error and `Hero`/`JobList` swallow errors with empty `catch`, so a network/server failure displays "Không tìm thấy việc làm phù hợp". Separate error state (with retry) from empty state. `P1`
- [ ] **NEW-35 · No way back from a filtered view, and the sidebar desyncs.** Once `onFilter` sets results, the default view (categories, featured) only returns after a page reload; the sidebar chips stay highlighted when results actually came from the Hero search or a category click (extends BUG-10). Add "clear filters", active-filter chips and one source of truth (URL query). `P2`
- [ ] **NEW-36 · Three different access rules for the same job data.** `JobCard` opens a login modal for *any* click when logged out, `/jobs/:id` is a public route, and `/jobs` is private (BUG-15, NEW-10). Each `JobCard` also mounts its own `LoginModal` (N hidden modals for N cards). Pick one rule (public read, login for save/apply) and lift the modal to the page. `P2`
- [ ] **NEW-37 · Nullable fields render badly.** `salary` is nullable but `JobCard` always renders the chip `💰 {job.salary}` (empty chip or "null"); a missing website becomes a dead `href="#"` link in `JobDetail`; `job.company.charAt(0)` assumes a non-empty name. Render conditionally. `P2`
- [ ] **NEW-38 · Layout/a11y gaps on the home page.** The category grid is a fixed `grid-cols-4` (unusable on phones); hero stats show `...` forever (or `0+`) if the stats call fails; the saved/applied/login modals use a near-opaque white backdrop, a bare "x" close button with no accessible name, no focus trap and no `Esc`; emoji-only buttons (❤️/🤍, 🔍) have no label; "Xem tất cả" and "Xem chi tiết" are `<a href>` full reloads (BUG-08). `P2`
- [ ] **NEW-39 · `JobDetail` effect has no abort/cleanup.** Moving quickly between related jobs lets an older response overwrite a newer one; error text is English and any failure redirects home (see NEW-28). Use an `AbortController`/TanStack Query keyed by id. `P3`
- [ ] **NEW-40 · Hard-coded contact details and year.** `jobhot@gmail.com` and `0987 654 321` appear in both `Contact.jsx` and `Footer.jsx`, `© 2026` is typed by hand, and the "40,000+ / 15,000+" numbers are repeated in `Landing` and `About` (BUG-34). Confirm the contact details are real and yours; move all of it to one config module. `P3`
- [ ] **NEW-41 · Crawler rules are empty.** `robots.txt` has an empty `Disallow:` (everything allowed, including `/server/`), no sitemap, and no `noindex` for `/login`, `/register`, `/forgot-password`, `/employer`, `/admin`. `P3`

**Quality-of-life & practices picked up in this pass** (also added to §5–§7): global session-expiry handler (NEW-33), error-vs-empty state components (NEW-34), clear-filters + active chips (NEW-35), soft-delete/archive policy (NEW-31), one config module for site constants (NEW-40).

---

## 3e. 🆕 Fifth-pass findings (full back-end re-read + admin/employer dashboards, 2026-11-28)

### 3e-A. Corrections to earlier statements (so nobody builds on wrong assumptions)

| Earlier item | What it said | What the code actually does |
|---|---|---|
| SEC-09 | Tokens have a 7-day lifetime | `decodeTokenPayload()` never reads `exp` → tokens are valid **forever** (NEW-42) |
| NEW-33 | After 7 days the home list is blank until logout | Impossible on PHP (no expiry); becomes real only in the .NET build |
| NEW-15 | Oversize avatar is silently dropped | UI always shrinks avatars to ≤400 px JPEG; only direct API calls hit the 2.8M-char branch |
| NEW-27 | Contact ignores the fetch result | Worse: a *thrown* error also sets `sent = true` (`Contact.jsx:59-60`) |
| §4 "accent-insensitive `utf8mb4_unicode_ci`" | Implied the tables already use it | They do **not** — see NEW-45 |

### 3e-B. New findings

**Security / back end / database**
- [ ] **NEW-42 · Tokens never expire and can't be revoked.** `createLoginToken` writes `exp = now + 604800`, but nothing ever verifies it (and nothing verifies the signature either — SEC-01). A token captured once (log, shared screenshot, old browser profile) works indefinitely; "log out" only clears `localStorage`; a suspended or deleted user's old token keeps working for every endpoint that only needs an id. Fix together with SEC-01/SEC-09: validate signature + `exp` + `iss/aud` on every request and re-check the user's status. `P1`
- [ ] **NEW-43 · Wrong-typed JSON crashes every endpoint with an empty 500.** All handlers do `trim($body['x'] ?? '')` / `strlen($body['avatar'])` on raw JSON values. In PHP 8, `trim([])` and `strlen([])` throw `TypeError`; with `error_reporting(0)` the client receives an empty 500 (and `Dashboard.apiFetch` then throws "Invalid response"). Unauthenticated endpoints (`login`, `register`, `forgot-password`, `contact`, `verify-otp`) are reachable with `{"email":[]}`. Extends NEW-14. `[verify]` on the deployed PHP version. `[.NET]` model binding + validators reject this with a 400 ProblemDetails. `P2` **Confirmed live (10th pass):** `POST action=login` and `action=forgot-password` with body `{"email":[],...}` both return a bare HTTP 500 with an empty body on the real running server (PHP 8.3). No longer `[verify]`.
- [ ] **NEW-44 · `jobs.status` defaults to `'active'` in the schema.** Anything that inserts a job without naming a status (the future employer endpoint, an import script, a seed) skips moderation. Default must be `pending` (and `closed` only by explicit action). Check the seed too — all seeded jobs are intentionally active, but production data should not rely on a default. `P1`
- [ ] **NEW-45 · Collation/idempotency problems in `jobhot.sql`.** (a) `CREATE DATABASE … COLLATE utf8mb4_unicode_ci` does not propagate: every table declares `DEFAULT CHARSET = utf8mb4` **without** a collation, so tables get the charset's default (`utf8mb4_general_ci` on older MariaDB, a different default on 11.x) — meaning the case/accent behaviour of the `email` UNIQUE index and of every `LIKE` search depends on the server version. (b) Seed `INSERT`s use explicit ids and no `IGNORE`/upsert, so importing twice fails halfway with duplicate keys; `CREATE TABLE IF NOT EXISTS` never upgrades an older table. `[verify]` with `SHOW TABLE STATUS`. Declare collation per table/column in EF Core, test Vietnamese search (`đ/Đ`, tone marks) on the pinned MariaDB version. `P2`
- [ ] **NEW-46 · CV payload and filename are stored unvalidated.** `update-profile` accepts any string ≤14M chars as `cv_data` (not checked as base64 or as a PDF/DOCX) and any `cvName` as `cv_name` (no extension allow-list, no path/control-character stripping). Harmless today because CVs are never served, but the first download endpoint will inherit path-traversal / header-injection / stored-content risks unless names are discarded server-side and a random storage name is used (extends SEC-12, SEC-28). `P2`
- [ ] **NEW-47 · `.htaccess` provides no protection.** Verified content: only `RewriteRule … E=HTTP_AUTHORIZATION` and `SetEnvIf Authorization`. Add `Options -Indexes`, a `FilesMatch` deny for `\.(sql|md|json|lock|log|env)$`, a deny for `PHPMailer/` (or delete the folder, SEC-04), and `php_flag display_errors off` explicitly instead of relying on `error_reporting(0)` in code. Only relevant if the PHP build is exposed at all. `P1`

**Front end — admin & employer**
- [ ] **NEW-48 · Admin dashboard hangs forever on any failure.** `UsersTab`/`JobsTab`/`CategoriesTab` call `setLoading(false)` only inside the success path of `.then(...)` — no `.catch`/`.finally` — so a network error, a 401 HTML page or a non-JSON body leaves the spinner on forever. `saveEdit` does `setSaving(true)` then `await`s without `try/finally`, so a thrown error leaves the button disabled permanently; `deleteUser`, `deleteJob`, `del`, `setStatus` have no `try/catch` at all (unhandled rejection, modal stays open, no toast). The overview stats call has no `.catch` either (cards stay `—`). Put loading/error state in one data hook (TanStack Query) and use `finally`. `P1`
- [ ] **NEW-49 · Employer dashboard reads fields the API doesn't return.** `Employer.jsx` renders `job.posted` (API: `created_at`) and `job.type` (API: `work_type`), so every API-loaded job shows a blank type chip and "—" as the date; the edit form pre-fills `category`/`type` from `job.category`/`job.type` (API: `category_name`/`work_type`), so **editing an existing job silently resets its category to "Công nghệ thông tin" and type to "Full-time"** in the local copy. Newly created local jobs use yet another shape (`posted`, `type`, `category`). One typed `Job` DTO + mapper fixes this (§8). Related to BUG-25/29. `P1`
- [ ] **NEW-50 · Employer company tab can wipe the profile after a failed load.** `CompanyTab` only fills the form `if (data.success && data.data)`; an unsuccessful response (401, 404, 500 JSON) shows an empty form with **no error** (the error banner is only set in `catch`). The employer can then press Save: `company/address/bio` are `required`, but email/phone/website/size can be blank, and the server writes them all (NEW-13 — including an empty login email). Show the server error, disable Save until the load succeeded, and make updates partial. `P1`
- [ ] **NEW-51 · Candidate CV modal ships demo placeholders and crashes on real data.** `CVModal` shows an unclickable "📄 CV đính kèm: CV_<name>.pdf" (filename invented from the candidate name) next to the literal text **"(Demo - chưa tích hợp backend)"**, and reads `candidate.skills.map`, `.bio`, `.education`, `.location`, `.phone` — none of which `get-applied-jobs` returns. Remove the demo text/fake link now; build the real CV download with SEC-28's rules. Part of BUG-27. `P1`
- [ ] **NEW-52 · Admin job moderation semantics are unclear.** The "✅ Duyệt" button appears for `closed` jobs too (so "approve" and "reopen" are the same action) and "🚫 Đóng" is the only way to reject a `pending` job — there is no `rejected` state, no reason, no notification to the employer and no audit entry. Add `rejected` + `reject_reason`, separate "reopen", and log the actor/time (extends SEC-19). `P3`
- [ ] **NEW-53 · Registration lets employers skip the company name.** The role step only checks that a role was picked (`Register.jsx:239`); the company field (employer) and industry (seeker) are optional on the client **and** the server (`$company ?: null`). The employer lands on a dashboard with an empty company and `jobs.company` is `NOT NULL` later. Also the client email regex `/\S+@\S+\.\S+/` is looser than the server's `FILTER_VALIDATE_EMAIL`. Require company for employers (client + server), share one validator. `P2`
- [ ] **NEW-54 · Register avatar picker edge cases.** No `img.onerror`/`reader.onerror`: an undecodable file (HEIC, corrupt image) leaves the form with no preview and no message; the canvas export is `image/jpeg`, so transparent PNG/WebP avatars get a **black** background. Handle errors, fill with white (or export PNG/WebP), and show the real size limit. `P3`
- [ ] **NEW-55 · Admin toast timer race and empty-name colours.** `toast()` starts a new `setTimeout(…, 3000)` without clearing the previous one, so a second toast fired within 3 s is wiped when the *first* timer expires; the toast has no `role="status"`/`aria-live`. `getAvatarColor("")` computes `AVATAR_COLORS[NaN]` (no background → white initials on white) and `getInitials` in `Employer.jsx` has no default (NEW-26). Use a toast queue/library and null-safe helpers. `P3`
- [ ] **NEW-56 · Session cleanup is copy-pasted in four places** (`Header`, `Dashboard`, `Employer`, `Login`) with the same hard-coded key list. Today it covers every key that is set (verified), but the next stored key will leak across accounts on a shared computer. Extract `clearSession()` / `useAuth().logout()`, which also notifies other tabs (`storage` event) and, after the migration, revokes the refresh token. `P3`
- [ ] **NEW-57 · Employer job form validation is minimal.** The deadline `<input type="date">` has no `min`, so past deadlines are accepted; no `maxLength` on title/salary/description; location and category are free display strings rather than ids; the 900 ms fake delay (`setTimeout`, line 239) pretends a save happened (BUG-25). Validate with zod, enforce `deadline ≥ today (Asia/Ho_Chi_Minh)`. `P2`

### 3e-C. Verified correct in this pass (don't re-investigate)
- Every SQL statement still uses prepared statements; dynamic `SET`/`WHERE` fragments come from fixed column lists (`update-profile`, `admin-update-user`, `admin-update-job`) — SQL injection: **PASS**. `update-profile` is a proper whitelist (no mass assignment).
- No `dangerouslySetInnerHTML`/`innerHTML`/`eval`/`window.open` in `src/`; the only dynamic `href` that needs validation is `JobDetail.jsx:349` (SEC-11); that link already has `rel="noopener noreferrer"`. All `<img>` tags have `alt`.
- Logout clears all 8 keys that are ever written to `localStorage` (NEW-56 is about duplication, not a leak).
- `package.json`/lockfile: `axios 1.15.0`, `react-router-dom 7.14.1`, `vite 6.4.2`, `react 18.3.1`, `tailwindcss 4.2.2`; `npm audit` still reports 12 findings (1 low, 1 moderate, 10 high), all with a fix available (SEC-24).

### 3e-D. Practice notes picked up
- **API response envelopes are inconsistent** (this is why the client has `data.data?.jobs ?? data.jobs`): `get-jobs`/`get-saved-jobs` → `data.jobs`; `get-job` → `data` *is* the job; `get-applied-jobs`/`get-users` → `data` is a bare array; `admin-get-users` → `data.users`; `get-categories` → `data.categories` with `label`, while `admin-get-categories` returns raw rows with `name`. `get-saved-jobs` also overwrites the saved-row `id` with `job_id`. Define one envelope + one DTO per entity in the OpenAPI contract before the TS conversion.
- Add a **`clearSession()` + `useAuth()`** pair and a single **`useApiQuery`** hook before touching the dashboards (fixes NEW-48/49/50/56 together).

---

## 3f. 🆕 Sixth-pass findings (routing, shell, landing, foundations — 2026-11-28)

Method: re-extracted the archive, re-ran the metric checks (identical to the fifth pass), then read the files the earlier passes only skimmed. Every item below was confirmed in code; nothing was run (the app still has no `vite.config` or database).

### 3f-A. New findings

- [ ] **NEW-58 · Header has an empty `<nav>` and an oversized logo.** `Header.jsx` renders `<nav className="grow flex gap-1" />` with no children, so signed-in seekers have no site navigation (Jobs, Companies, About, Contact) — only the avatar menu. The logo is `h-24` (96 px) inside `py-4`, so the header is ≈128 px tall on every page and eats a third of a phone screen. Add real navigation + a mobile menu; cap the header at ~64 px. `P2`
- [ ] **NEW-59 · Deep links and "resume after login" are lost.** `PrivateRoute` redirects with `<Navigate to="/login" replace />` and passes no `state.from`; `Login` then always navigates by role (`/jobs`, `/employer`, `/admin`). A shared link, a saved search, or BUG-17's "apply while logged out" can never return the user to where they were. Pass `state={{ from: location }}` (or `?next=`, validated against an allow-list to avoid open redirects) and honour it after login. `P2`
- [ ] **NEW-60 · Employers and admins are offered "Ứng tuyển" / "Lưu".** `JobDetail.jsx` never reads the role (no `role` reference in the file), so every signed-in account sees the seeker apply/save panel and hits the endpoints that SEC-08/BUG-18 say don't check role. Gate the panel by role in the UI (show "Bạn đang đăng nhập với tài khoản nhà tuyển dụng" instead) **and** on the server. `P1`
- [ ] **NEW-61 · Marketing claims on `Landing` that the product can't back up.** "Nền tảng tuyển dụng **#1** Việt Nam", "Hàng nghìn công ty hàng đầu", "hàng triệu ứng viên", and "thông tin cá nhân được **mã hoá** và bảo vệ theo tiêu chuẩn cao nhất" — while CVs sit as plaintext base64 in a `LONGTEXT` column (SEC-12) and the seed data has 14 users. Unsubstantiated superlatives and security claims can create legal exposure (advertising / consumer-protection / personal-data rules — check with counsel) and destroy trust the first time a user looks. Replace with true, specific copy; only claim encryption once it exists. Extends BUG-34. `P1`
- [ ] **NEW-62 · Landing dead ends.** All eight "Ngành nghề nổi bật" tiles link to `/register`, not to a filtered job list; there is no search box on the landing page at all; on phones "Về chúng tôi" and "Liên hệ" are `hidden sm:block` with **no hamburger replacement**; and `Landing` carries its own inline footer that duplicates `Footer.jsx` with different links and styling. Make tiles link to `/jobs?category=<id>`, add a search-first hero, a mobile menu, and reuse one `Footer`. `P2`
- [ ] **NEW-63 · Footer links go to the wrong places and legal pages are missing.** "Tìm việc làm" → `/` (landing), "Quản lý tuyển dụng" → `/employer` (guests are bounced to login, seekers to `/`), two entries both point at `/contact`, and there is no Privacy, Terms or Cookie link (needed for SEC-20). Fix targets; add the legal pages. `P2`
- [ ] **NEW-64 · Form labels are mostly not associated with their inputs.** 34 `<label>` elements vs 4 `htmlFor` in the whole of `src/` (3 in `Login`, 1 in `Register`). `[verify]` whether the rest wrap their input; if not, screen readers announce unlabeled fields and clicking the label doesn't focus the input. Use one `<Field label=… error=…>` component that wires `id`, `htmlFor`, `aria-describedby` and `aria-invalid`. `P2`
- [ ] **NEW-65 · Page-shell and CSS foundations are empty.** `index.html` has no meta description, Open Graph tags, `theme-color`, `<noscript>` or font loading, and does **not** link `public/manifest.json` (so the CRA manifest is dead as well as wrong — BUG-03). `index.css` is `@import "tailwindcss"` plus one `fadeIn` keyframe: no `@theme` tokens, no font stack (the app falls back to the browser default), no `prefers-reduced-motion` override, and `.animate-fadeIn` is global. This is the starting point for §10b's design tokens. `P2`
- [ ] **NEW-66 · Un-cleared timers.** `JobDetail` schedules `setTimeout(() => navigate('/'), 2000)` in two error paths and never clears it — a user who clicks elsewhere within 2 s is still yanked home, and StrictMode's double effect run can queue two redirects; `UserProfileModal.jsx:131` uses the same un-cleaned pattern. Store the timer id and clear it in the effect cleanup (or drop auto-redirects for an inline retry — NEW-28). `P3`

### 3f-B. Checked and disproved (don't chase)
- "The password show/hide button submits the login form" — **not a bug.** `Login`, `Register` and `Contact` give their toggle/secondary buttons an explicit `type="button"` (a quick per-line `grep` first suggested otherwise because the attribute is on the next line of multi-line JSX). Keep doing this and add the ESLint rule `react/button-has-type` so it stays true.

### 3f-C. Practice notes picked up
- Add `react/button-has-type`, `jsx-a11y/label-has-associated-control` and `jsx-a11y/anchor-is-valid` to the lint config (§7) — they would have caught NEW-63/64 mechanically.
- Add a **route manifest** (`routes.ts`) holding path, access rule (public / seeker / employer / admin), and default redirect, used by `PrivateRoute`, the header and the footer so links can't point at a route the viewer can't open (NEW-59, NEW-63).
- Add a **content review** step before launch: every number, superlative and security statement on Landing/About must have a source or be removed (NEW-61).

---

## 3g. 🆕 Seventh-pass findings (design review of the Ember pack, 2026-11-28)

Method: rendered all six frames in headless Chromium, measured contrast ratios with the WCAG formula, compiled `tokens.css` with Tailwind 4.3.5, checked glyph coverage of the font packages and re-rendered the frames **with the real fonts** (the first screenshots used fallback fonts because the sandbox has no internet — layout was re-verified with Fraunces/Be Vietnam Pro loaded from the npm packages). Items marked ✅ are **fixed in the delivered `docs/design/` files**; the rest are open.

- [x] ✅ **NEW-67 · `tokens.css` did not compile.** Tailwind v4 rejects `@utility` nested in `@supports`/`@media` (error text: "@utility cannot be nested") and a duplicated `glass` utility. Revision 2 keeps one `@utility glass` with the `@supports` and `prefers-reduced-transparency` fallbacks inside it (compiles on 4.3.5). Adopting rev 1 would have failed the first build.
- [x] ✅ **NEW-68 · Outlined buttons lost their outline** in the frames: `border:1.5px solid …` was followed by `border:0` in the same inline style ("Lưu việc làm", "Lọc"). Fixed in the frames. Lesson for DES-04: build one typed `Button` with variants instead of ad-hoc per-element borders.
- [x] ✅ **NEW-69 · Layout defects:** "Tìm việc" wrapped onto two lines on the desktop home search; the jobs-page search bar (860 px) did not align with the 1200 px content width; on mobile the "Lọc" button overflowed the card edge (`input` without `min-width:0`); mobile frames showed a white strip below the cream wrapper. All fixed; buttons now `nowrap`.
- [x] ✅ **NEW-70 · Three apply buttons on one desktop screen** (sticky summary bar + side panel, plus the header). Removed the duplicate bar on desktop; the side panel is now `sticky`. Rule for the build: the sticky apply bar exists on mobile, and on desktop only appears (IntersectionObserver) when the panel has scrolled out of view.
- [x] ✅ **NEW-71 · "One orange" rule broken by the frames themselves.** Static fact tiles (salary, location, type) used `ember-soft`, which direction §9 reserves for action/new/urgent. They now use the neutral `sunken` token; only the deadline tile is warm (`warn-soft`) and says "còn [n] ngày" in text, so urgency is not colour-only.
- [x] ✅ **NEW-72 · Mobile bottom nav had empty placeholder squares** and the active state was colour-only. Now real line icons, a pill behind the active icon **plus** bold label, and `aria-current="page"`.
- [x] ✅ **NEW-73 · Mobile home search had no location field** (desktop does). Added.
- [x] ✅ **NEW-74 · Control boundaries too faint.** `line` `#EADFD3` is 1.25:1 on cream (1.31:1 on white) — fine for decorative card borders, a WCAG 1.4.11 failure for a control's only boundary. Added `line-strong` `#857668` (4.4:1 on white) and documented that `line` is decorative only. (Contrast claims in `direction.md` §4 were re-computed and are correct: ink 17.3, muted 7.1, ink-on-ember 5.9, ember-deep 5.4/5.7, ember-deep-on-ember-soft 4.8; **white on ember is 3.1:1 and fails — keep the rule.**)
- [ ] **NEW-75 · Job search page is thin for what it must do.** Missing: sort control, pagination/"load more", salary-range / level / posted-within filters (needed by the structured-salary plan, BUG-10/§5), result count placement for screen readers (`aria-live="polite"`), and loading / empty / error states (designed in `direction.md` §11 as "not designed yet"). `P1`
- [ ] **NEW-76 · Job card must be a real link.** In the frames the title is plain `<b>`; in the build make the **title an `<a>`** with a stretched hit area (card is one tab stop), keep the bookmark as a separate `<button aria-pressed>` with an accessible name that includes the job title ("Lưu việc: Frontend Developer"), and give company logos `alt=""` (decorative, name is adjacent). `P1`
- [ ] **NEW-77 · "Mới" chip needs a rule** (e.g. posted < 72 h, computed server-side) — otherwise it will drift into decoration and dilute the orange signal. Same for the deadline chip thresholds (≤ 7 days → warn). `P2`
- [ ] **NEW-78 · Frames are inline-style HTML and load Google Fonts from a CDN.** Fine as reference; do not copy markup into the app (DES-04/DES-06 rebuild with Tailwind tokens) and self-host fonts (DES-02). `P2`
- [ ] **NEW-79 · Home hero leaves a large empty area under the search on desktop** (left column ends ~200 px above the orange panel) and the full-bleed orange panel is the heaviest object on the page. Consider vertically centring the hero text against the panel and testing a lighter treatment (cream card with an ember top rule) — a design judgement for the owner, not a defect. `P3`
- [ ] **NEW-80 · Display type line-height rule** — Fraunces at 64 px is clean at `line-height: 1.15`; all-caps or stacked-diacritic Vietnamese headings need ≥ 1.25 and no `overflow: hidden` on heading wrappers (diacritics would clip). Put it in the `font-display` token docs. `P3`

---

## 3h. 🆕 Eighth-pass findings (agent setup + Ember pack, 2026-11-28)

Method: unpacked `jobhot-update.zip` (19 files, no application code); ran `bash -n` on the script; compiled `tokens.css` with `@tailwindcss/cli` (tailwindcss 4.3.5); recomputed every contrast ratio claimed in `tokens.css`/`direction.md` with the WCAG formula; linted the six frames for landmarks, labels, button types, heading order, sizes and off-token colours; ran an ID/reference integrity check on this file; fetched the `frontend-design` skill page; spot-checked 12 earlier code findings against the last code archive.

### 3h-A. Agent setup (`AGENTS.md`, `CLAUDE.md`, script)

- [x] **NEW-81 · `AGENTS.md` calls the design a *locked decision*, but the design is not approved.** `AGENTS.md` lists "Ember" under *Locked decisions*; `docs/design/direction.md` is headed "DRAFT for approval", §12 still has three open owner questions (brand check vs competitors, logo, Fraunces), and DES-01 says approval "blocks everything below". Agents following `AGENTS.md` will start rebuilding the UI on an unapproved brief. Reword to "proposed — see DES-01" until a dated approval line exists in `direction.md` (or an ADR), and have CI refuse DES-03+ PRs while `direction.md` says DRAFT. `P1` **[Fixed in the 11th pass: `AGENTS.md` now lists Ember as *proposed — pending DES-01* instead of *locked*.]**
- [ ] **NEW-82 · The skills script is not enforced anywhere.** `scripts/check-agent-skills.sh` is correct (`bash -n` passes; it checks `.agents/skills/<name>/SKILL.md` or `.claude/skills/<name>/SKILL.md` for all 13 skills) but nothing runs it: no CI workflow and no Claude Code session hook are in the repo. "Mandatory" is still prose — the failure `agent-architecture-audit` describes. Add a CI job, a session-start hook (see Claude Code's hooks docs), and a PR-template checkbox "Skills applied: …" that CI verifies is filled in. The script only proves a skill is *installed*, never that it was *followed*. `P1`
- [x] **NEW-83 · `frontend-design` install command was unverified — now verified.** The skill's page gives `npx -y skills add affaan-m/everything-claude-code --skill frontend-design -y` (installs to `.agents/skills`, and `.claude/skills` for Claude Code). **Still to do in the repo:** `AGENTS.md` and the script's closing message still say "confirm its install command" — replace with the real command so the gate can pass. `P2`
- [ ] **NEW-84 · Skills are third-party instructions installed with `npx -y` and no pinning.** The marketplace states it is an independent directory, not affiliated with Anthropic, and a `SKILL.md` steers the agent that reads it — a supply-chain / prompt-injection surface. Read each skill once before adopting; pin to a version/commit if the skills CLI supports it `[verify]`; **commit the installed skill folders (or a lockfile)** so changes show up in code review instead of being fetched fresh on every machine and CI run; re-review on update. `P2`
- [ ] **NEW-85 · The gates `AGENTS.md` names do not exist yet.** `package.json` has only `dev`, `build`, `preview` — no typecheck, lint, format or test script; there is no CI workflow and no .NET solution — yet `AGENTS.md` says "a red gate blocks merge" and "never bypass a gate", and gives agents no commands to run. Add a **Commands** section (`npm run typecheck|lint|test|build`, `dotnet test`, or `make check`) to `AGENTS.md` as each gate lands, and make "scaffold the gates" the first Phase-1 PR (§7, §11). `P1`
- [ ] **NEW-86 · `TODO.md` has outgrown what an agent can load.** ≈130 KB / ≈33,000 tokens / ~890 lines; 169 open items with IDs plus ~190 open checklist lines; seven dated "pass" paragraphs in the header; 35 open items with no `P0–P3` tag; some findings appear three times (item + correction + later item). `AGENTS.md` says "the detail lives in `TODO.md`", so agents will skim or spend most of their context before starting. Split into `docs/todo/` (`security.md`, `bugs.md`, `edge-cases.md`, `features-qol.md`, `migration-dotnet-ts.md`, `design.md`, `deploy.md`), keep IDs stable, add a short `ROADMAP.md` (ordered P0/P1 queue with dependencies), move the pass log to `docs/audit-log.md`, tag every open item, and add an ID-lint script (no duplicate/dangling IDs; every open item has a priority). *Integrity check run today: 177 IDs, 0 duplicates, 0 dangling references.* `P2`

### 3h-B. Ember design pack

- [ ] **NEW-87 · The focus ring disappears on dark surfaces.** `--color-focus` is `ink` (#1A1410) and `focus-ring` draws an ink outline, but `ember-desktop-home.html` has an ink-coloured band holding an ember button and links — an ink outline on an ink background is 1:1. Add a `focus-ring-inverse` (cream) utility and the rule "dark surfaces use the inverse ring"; check ≥ 3:1 against the surface each ring sits on (WCAG 2.4.11 / 1.4.11). `P1`
- [ ] **NEW-88 · Search fields remove their outline and nothing replaces it.** The hero/search inputs use `outline:0` (home desktop, jobs desktop, home mobile) and none of the six frames contains a `:focus-within` style, so keyboard focus is invisible in the most important control. In the build put the ring on the field wrapper (`focus-within:`), never remove an outline without a replacement, and add a lint/visual test. `P1`
- [ ] **NEW-89 · Landmarks, skip link and live regions are missing from the reference frames.** 5 of 6 frames have no `<main>` (only `ember-desktop-detail.html` does); none has a skip-to-content link or an `aria-live` region (NEW-75); the jobs and mobile frames have an `h1` but no `h2` outline ("Bộ lọc", "Kết quả"). Add to DES-05's acceptance criteria: `<header>`, labelled `<nav>`, one `<main id>`, `<footer>`, a skip link first in tab order, focus moved/announced on SPA route change. `P2`
- [ ] **NEW-90 · Off-spec details in the frames.** `#E8DDD0` (5 uses — the links in the dark band) is not a token; three primary buttons are 40 px tall while `direction.md` §3 keeps 48 px targets (and the app must work at 360 px); filter checkbox rows are `min-height:32px`. Use tokens only (add one for light-on-dark links), 44 px minimum touch targets (48 preferred), larger checkbox rows on touch. `P3`

### 3h-C. Verified in this pass (don't re-investigate)
- `docs/design/tokens.css` revision 2 **compiles** with tailwindcss 4.3.5, and `glass`, `focus-ring`, `bg-ember`, `rounded-control` are emitted when used.
- **All 15 contrast claims recomputed** (ink/cream 17.31, muted/cream 7.06, ink/ember 5.85, white/ember 3.12, ember-deep/cream 5.44, ember-deep/white 5.73, ember-deep/ember-soft 4.78, muted/sunken 6.47, line-strong/white 4.39, line-strong/cream 4.16, line/cream 1.25, warn-ink/warn-soft 7.15, success 5.72, danger 5.56, info 6.15): every one matches the stated value within 0.05. Extra pairs for the build: ember-deep on sunken 4.98, muted on ember-soft 6.21, muted on white 7.44.
- Frames: `<html lang>` and viewport present everywhere; every `<button>` has `type`; icon-only buttons have `aria-label`; every input is labelled (wrapping `<label>` or `aria-label`); one `h1` per frame; no `<img>` without alt (there are none).
- `AGENTS.md` ↔ §A.1: the 13 skills match the script's list; `CLAUDE.md` correctly imports `@AGENTS.md`.
- Spot-checks against the last code archive (all still true): empty `<nav>` and `h-24` logo in `Header`; no role handling in `JobDetail`; 34 `<label>` vs 4 `htmlFor`; `index.html` has no manifest link; Landing's "#1 / mã hoá / hàng triệu" claims; `jobs.status` defaults to `'active'`; `.htaccess` holds only the Authorization pass-through; `Contact` sets `sent` in both `try` and `catch`; `Employer` reads `job.posted`/`job.type`; line counts 856 / 861 / 641; no `vite.config`; 0 TypeScript files.
- **Not verifiable here:** whether the application code changed since the last archive (this zip has no `src/` or `server/`). Send the code again if you want a fresh code scan.

### 3h-D. Practice notes picked up
- Make "rule exists in prose only" a review smell: every rule in `AGENTS.md` should point to the command or CI job that enforces it (NEW-82, NEW-85).
- Treat skills like dependencies: reviewed, pinned, committed, updated deliberately (NEW-84).
- Keep the backlog agent-sized: one index, small topic files, stable IDs, an ID-lint in CI (NEW-86).
- Design acceptance criteria should include keyboard behaviour (focus visibility on every surface, landmarks, skip link) alongside colour and size (NEW-87/88/89).

---

## 3i. 🆕 Ninth-pass findings (tool-based scan of the last code archive, 2026-11-28)

Method: copied the archive to a scratch folder; `npm ci` from the lockfile; a temporary 3-line `vite.config.js` (`react()` + `tailwindcss()` plugins) to get a baseline production build; ESLint 9 with `eslint-plugin-react`, `react-hooks`, `jsx-a11y` (recommended rules) plus `react/button-has-type`; `npm audit`; byte-level checks of the image assets; then a line-by-line read of `UserProfileModal` and a targeted read of `ForgotPassword`. Nothing was run against a database.

- [ ] **NEW-91 · Changing the account email needs no re-authentication or verification.** `update-profile` (index.php) sets `users.email` immediately for any valid token, checking only format and uniqueness. Combined with tokens that never expire (NEW-42) and the OTP reset that mails a code to whatever address is on the account, anyone who obtains one token (log, shared screenshot, forged token — SEC-01) can switch the email to their own, reset the password, and **permanently take over the account**. Require the current password (or a fresh login), send a verification link to the *new* address before switching, notify the *old* address, and revoke other sessions. `[.NET]` `P1`
- [ ] **NEW-92 · A failed profile load can overwrite the account email with a placeholder** (sharpens BUG-19). `UserProfileModal` initialises state with `email: 'user@email.com'` and `name: 'Người dùng'`; if the load request fails or `localStorage` is empty, the form still shows those values with **Save enabled**, and `update-profile` accepts them (valid format, unique check passes for the first account — the next user gets a confusing 409 "email used by another account"). Even on success the nulls `gender`, `industry`, `experience` are replaced by invented defaults (`'Nam'` for gender). Separately, the server writes `?: null` for every omitted/blank field, so any client that sends a partial body **wipes** the rest. Fix: disable Save until the load succeeded, no UI defaults persisted, send only changed fields (`PATCH`), and never fall back to a fake identity. `P1`
- [ ] **NEW-93 · The logo and favicon cost 334 KB each.** `src/assets/img/Logo.png` is 762 × 615 px / 334 KB but is displayed 40–112 px tall (`Header` `h-24`, `Landing` `h-10`, `ForgotPassword` `h-28`) and is imported in four files; `public/favicon.ico` is **byte-identical to `Logo.png`** (a PNG with an `.ico` extension), fetched by every visitor. Replace with an SVG logo (or ≤ 20 KB WebP with `srcset`), a real multi-size favicon + `apple-touch-icon`, and fix the header height (NEW-58). `P2`
- [ ] **NEW-94 · Build baseline: one 396 kB bundle, no code splitting.** With the 3-line config the project builds in ~3 s — so **BUG-03 is only the missing/ignored config file**, nothing else blocks the build. Output (Vite 6.4.2): `index-*.js` **395.7 kB (115.5 kB gzip)**, `index-*.css` 41.7 kB (7.6 kB gzip), `Logo-*.png` 342 kB. All ten pages, including the 861-line employer and 641-line admin dashboards, ship in the entry chunk because there is no `React.lazy` / route splitting. Lazy-load `Dashboard`, `Employer`, `Register`, `ForgotPassword`, `Contact` and `About`; set a CI size budget (e.g. `size-limit`) with the baseline above recorded in the PR; measure again after the redesign. `P2`
- [ ] **NEW-95 · ESLint baseline: ~138 problems in all 25 files (estimate — see NEW-104 for the measured count).** Breakdown: 75 `react/button-has-type`, 27 `jsx-a11y/label-has-associated-control` (most in `UserProfileModal.jsx` from ~line 188), 10 `click-events-have-key-events` + 10 `no-static-element-interactions` (clickable `<div>`s: `JobCard`, modal backdrops), 7 `react-hooks/set-state-in-effect`, 5 `no-unused-vars`, 3 `no-empty` (`Hero`, `JobList`, `Contact.jsx:73`), 1 `react-hooks/exhaustive-deps` (`UserProfileModal.jsx:86`, effect uses `loadUserProfile` but depends only on `isOpen`). Dead code found: `getSectionTitle` (`Dashboard`), `getDaysLeft` and an unused `loading` state (`Employer`, so the company tab has no loading indicator). Use this as the lint-debt baseline for the new gate (§7): fix by rule in small PRs, no blanket `eslint-disable`. `P2`
- [ ] **NEW-96 · OTP inputs miss mobile autofill and the countdown is client-only.** The six OTP boxes set `inputMode="numeric"` and handle paste, but none has `autoComplete="one-time-code"`, so iOS/Android can't offer the emailed/SMS code; the 60 s resend countdown is a client timer only (throttled in background tabs; the server enforces no cooldown — SEC-06). Add the attribute to the first box (or use one input with `maxLength=6`), keep Backspace/arrow navigation, and enforce the cooldown server-side. `P3`

### 3i-B. Checked and not a bug (don't chase)
- **75 buttons lack `type`, but none of them is inside a `<form>`.** Every one of the 10 `<form>` blocks in `src/` (Login, Register ×2, ForgotPassword ×3, Contact, Employer ×2, UserProfileModal) was checked: all buttons inside them have an explicit `type`. So there is **no accidental-submit bug** today (consistent with §3f-B); `react/button-has-type` is still worth enforcing.
- `npm audit` is unchanged: 12 findings, all fixable with `npm audit fix` (SEC-24).

### 3i-C. Practice notes picked up
- Run the linter once now and **commit the baseline** (rule counts per file) so the new gate can be "no new problems" from day one, then burn the debt down by rule.
- Record bundle size, ESLint counts and `npm audit` counts in the PR description for every front-end PR until the CI budget exists.
- Never ship UI placeholders that look like data (`user@email.com`, `Người dùng`, `Nam`) — use empty states and disabled controls (NEW-92).

---

## 3j. 🆕 Tenth-pass findings (the project was actually run, 2026-11-28)

Method: this pass stopped reading and linting the code in isolation and **ran it**. Installed PHP 8.3.6 and MariaDB 10.11.14 in a clean container, imported `server/jobhot.sql` exactly as a new developer would (`mariadb -uroot < jobhot.sql`, no extra flags), started the PHP built-in server over the imported database, and sent it real requests (including a hand-forged JWT). Separately, `npm ci`, the same temporary `vite.config.js` from the 9th pass, and `eslint@9` with the exact plugin set named in `AGENTS.md` §A (`react`, `react-hooks`, `jsx-a11y`, plus `react/button-has-type`) were installed and run for real, not estimated.

### 3j-A. New findings

- [ ] **NEW-97 · The seed data for `jobs`/`applications`/`saved_jobs`/`talent_pool` does not import.** `jobhot.sql`'s `INSERT INTO jobs (...)` names **25 columns** but 7 of its 10 value-tuples (rows 4–10) supply only **24 values** — a trailing `company_description` (or an adjacent nullable column) is missing. MariaDB rejects the whole statement (`Column count doesn't match value count at row 4`) and **aborts the rest of the file**, so every `INSERT` after it in the same `mariadb` invocation — `applications`, `saved_jobs`, `site_ratings`, `talent_pool` — never runs either. Net effect: a developer who follows the README/AGENTS instructions gets **14 users and 16 categories but 0 jobs, 0 applications, 0 saved jobs, 0 ratings, 0 talent-pool rows** — an unusable demo with every list page empty, and any manual QA against "the seed data" (including earlier passes' `admin-get-stats` sanity checks) was silently checking a near-empty database. Fix the tuple(s) to 25 values each (or generate the file from a script that can't drift), and add a CI step that imports the seed into a throwaway MariaDB and asserts non-zero row counts per table. `P0` for anyone running this locally — it blocks every other manual check. **[Correction, 11th pass — see NEW-110: the missing value is in the middle (one `NULL` short before `company_description`), so appending `NULL` still fails.]**
- [ ] **NEW-98 · `jobhot.sql` has no `SET NAMES`, so importing it with a non-utf8mb4 client double-encodes every Vietnamese string and emoji.** The file opens with `CREATE DATABASE ... CHARACTER SET utf8mb4`, which only sets the *server-side* default for new connections — it does not change the *importing client's* session charset. A stock Ubuntu/MariaDB install's client default is `latin1` (verified: `character_set_client` was `latin1` here before any override). Importing the file as-is with such a client silently writes double-encoded bytes (`Công nghệ thông tin` becomes `CÃ´ng nghá»‡ thÃ´ng tin` *in the stored data*, confirmed via `HEX()` on the raw column — this is not a display bug, the wrong bytes are on disk) and nothing errors. Reproduced and fixed live: prefixing the import with `SET NAMES utf8mb4;` (or `mariadb --default-character-set=utf8mb4 < jobhot.sql`) stores the correct bytes. Add the `SET NAMES utf8mb4;` line to the top of the seed file itself so the fix doesn't depend on every importer remembering a flag; re-check any already-corrupted environment. Extends NEW-45. `P1`
- [ ] **NEW-99 · Confirmed: a handful of malformed/forged requests the earlier passes reasoned about actually break the live server.** Three checks run against the started API, all reproducing exactly as predicted: (a) SEC-01 — a JWT with payload `{"id":1,"role":"admin"}` and an arbitrary signature was accepted for `admin-get-stats` and `admin-get-users`, returning real admin data with zero valid credentials; (b) NEW-43 — `POST ?action=login` and `?action=forgot-password` with `{"email":[]}` both return a bare `HTTP/1.0 500` with an empty body; (c) the CORS header is a fixed `Access-Control-Allow-Origin: http://localhost:3000` regardless of the request's `Origin` (not reflected), so origin spoofing via CORS specifically is **not** an additional issue here — browsers calling from another origin are correctly blocked by the browser itself, even though the token problem in (a) means CORS was never the real protection anyway. No action beyond SEC-01/NEW-42/NEW-43, which already cover (a)/(b) as `P0`/`P1`; (c) is a confirmed non-issue, recorded so it isn't re-investigated.
- [ ] **NEW-100 · `jobhot.sql` is not idempotent and has no down-migration.** Re-running the file against an already-seeded database fails immediately on the first `INSERT` (duplicate primary keys) rather than upgrading or no-op'ing, and there is no corresponding `DROP`/teardown script, so CI or a developer must `DROP DATABASE jobhot;` by hand between runs. Add `INSERT ... ON DUPLICATE KEY UPDATE` or a `TRUNCATE`-then-insert pattern, and ship a `reset-db.sql` alongside it (extends NEW-45b).
- [ ] **NEW-101 · `otp_tokens` grows forever.** `forgot-password` inserts a fresh row every call and only ever sets `used = 1` on old rows for the same email — nothing deletes or archives expired/used rows. Low severity today (14 seed users) but unbounded growth on a real deployment; add a scheduled cleanup (`DELETE WHERE expires_at < NOW() - INTERVAL 1 DAY`) in the .NET migration or a PHP cron if PHP stays live longer than a few days. `P3`
- [ ] **NEW-102 · The `otp_tokens.email` is not backed by an index or a foreign key.** Every `forgot-password`/`verify-otp` call does `WHERE email = ?` with no index on that column (checked in the schema) and nothing ties the row to `users.id`, so a request for an email that doesn't exist in `users` (the function already checks this first, but a race between `register` and `forgot-password`, or a future endpoint that skips the check) can orphan OTP rows. Add an index on `(email, used, expires_at)` at minimum. `P2`
- [ ] **NEW-103 · `package.json` has zero `devDependencies` for linting or testing, contradicting the gate `AGENTS.md` describes.** `npm ls eslint` returns empty; there is no `.eslintrc`/`eslint.config.*`, no Vitest config, no Prettier config, and no CI workflow file anywhere in the archive. `AGENTS.md`'s "red gate blocks merge (typecheck, ESLint incl. jsx-a11y, Prettier, Vitest...)" describes a **target state that does not exist in this repo yet** — see §A.5. `P1`
- [ ] **NEW-104 · ESLint baseline, measured for real: 327 problems with `react/recommended` (includes `prop-types`), 144 without it.** Ran `eslint@9` + `eslint-plugin-react` + `eslint-plugin-react-hooks` + `eslint-plugin-jsx-a11y`, `react/recommended` rules plus `react/button-has-type`, across the 25 files in `src/`. With `prop-types` enabled (the plugin's own recommended default): **183** `react/prop-types` + **75** `react/button-has-type` + **27** `jsx-a11y/label-has-associated-control` + **10** `jsx-a11y/click-events-have-key-events` + **10** `jsx-a11y/no-static-element-interactions` + **7** `react-hooks/set-state-in-effect` + **6** `react/no-unescaped-entities` + **5** `no-unused-vars` + **3** `no-empty` + **1** `react-hooks/exhaustive-deps` = **327**, in 17 of the 25 files. Since this project has no `PropTypes` anywhere and is migrating to TypeScript (§8) rather than adding runtime prop validation, **144** (everything except `prop-types`) is the fairer baseline — this supersedes NEW-95's unverified "138" (close, but not re-derivable; use 144 going forward). The clickable-`<div>` files are confirmed: `AppliedJobsModal`, `JobCard`, `LoginModal`, `SavedJobsModal`, `UserProfileModal`, `Employer.jsx`, `JobDetail.jsx`. Commit this measured number, with the config used to produce it (`eslint.config.mjs`, not yet in the repo — part of NEW-103), as the lint-debt baseline. `P2`
- [ ] **NEW-105 · Build and asset numbers from the 9th pass are confirmed exactly, byte for byte.** Re-running `npm ci` + a 3-line `vite.config.js` + `vite build` on a fresh container reproduced the 9th pass's numbers precisely: build in 3.05 s, `index-*.js` 395.70 kB (115.46 kB gzip), `index-*.css` 41.84 kB (7.60 kB gzip), `Logo-*.png` 342.02 kB, and `md5sum` confirms `public/favicon.ico` and `src/assets/img/Logo.png` are byte-identical. No new information, recorded so NEW-93/NEW-94 can be marked **confirmed** rather than estimated.

### 3j-B. Agent-docs gap review (`AGENTS.md`, `CLAUDE.md`, `scripts/check-agent-skills.sh`)

The rules themselves read well and nothing in them is wrong, but running the project surfaced three gaps between what the docs assume and what the repo actually contains:

1. **The enforcement gate `AGENTS.md` describes does not exist yet** (NEW-103): no lint config, no test runner, no CI workflow, no pre-commit hook. An agent reading only `AGENTS.md` could reasonably assume "the gate" is already wired up and just needs to stay green; it needs to be *built* first. Recommend `AGENTS.md` state this plainly (see §A.5) so the first PR on this repo is "add the gate," not an assumption that it's running.
2. **Nothing tells an agent how to stand the project up locally** — there's a DB schema and a PHP API but no README/AGENTS section with the run commands, and (NEW-97/NEW-98) the obvious command (`mariadb -uroot < jobhot.sql`) silently produces a half-empty, mis-encoded database. Without this pass's findings, an agent would debug against data it doesn't realize is broken.
3. **`check-agent-skills.sh` only checks that skills are *installed*, not that the repo infrastructure they imply (lint config, test runner, CI file) exists.** That's fine as far as it goes — it does one job well — but it means "all skills installed" can be green while NEW-103's gate is still entirely missing; worth a one-line comment in the script so nobody reads a green run as "the repo is ready."

### 3j-C. Practice notes picked up
- **Run it, don't just read it.** Three separate items in this pass (NEW-97, NEW-98, NEW-104) were invisible to a careful code read and only surfaced by actually importing the SQL and executing the lint command — add "spin up the stack once" to the checklist for any agent's first session on this repo.
- **A seed file is a deliverable, not a side artifact** — it deserves the same import-it-and-check-row-counts verification as application code, ideally in CI (NEW-97/NEW-100).

---

## 3k. 🆕 Eleventh-pass findings (measured, not read — 2026-11-28)

Method: the new archive has no application code, so the last code archive was re-run. Installed PHP 8.3.6 + MariaDB 10.11.14, imported the seed (after repairing it — see NEW-110), started `php -S 127.0.0.1:8081 -t server`, and sent real requests with a hand-forged unsigned JWT (SEC-01 still accepted it). Installed the npm deps with `npm ci`, added a dev proxy, `npm audit`/`npm outdated`, compiled `docs/design/tokens.css` with Tailwind 4.2.2. Scratch data: 200,010 `jobs` rows for the scale probe. Nothing in the repo was modified. Every number below is from a command that was run; anything not run is tagged `[code-read]`.

### 3k-A. New findings

- [ ] **NEW-106 · Vietnamese search misses `đ`/`Đ` words typed without diacritics.** `jobs.title/company/location` use `utf8mb4_general_ci` (NEW-45: the database-level collation does not propagate). Live: `keyword=dao tao` → **0 jobs**, `keyword=đào tạo` → job 1, while `ke toan`, `giao duc`, `ky su` do match (the vowel diacritics fold, `đ` does not). Probed five collations with `LIKE` on `đào tạo~dao tao`, `kỹ sư~ky su`, `Đường Láng~duong lang`, `ĐÀO~dao`: `utf8mb4_general_ci` **1/4**, `utf8mb4_unicode_ci` **1/4**, `utf8mb4_unicode_520_ci` **4/4**, `utf8mb4_uca1400_ai_ci` **4/4** (MariaDB ≥ 10.10 only), `utf8mb4_vietnamese_ci` **0/4** (accent-*sensitive* — don't use it for search). Many users type without diacritics on phones, so this is a real "no results" source. Fix in a migration: set the searchable columns to `utf8mb4_unicode_520_ci` (or add a normalised `search_text` column / FULLTEXT index) and verify on a real MariaDB container `[verify: EF Core/Pomelo collation mapping]`. Add a Vietnamese fixture regression suite (with/without diacritics, `đ`, upper case). Also escape `%` and `_` in the keyword — today `keyword=%` returns every job. `P2`
- [ ] **NEW-107 · Every seeded deadline is in the past, so the demo shows no open job.** The 10 seeded `deadline`s run 2026-05-21 … 2026-06-30 and today is 2026-11-28; 9 rows are `status='active'`, so `get-stats` reports `jobs: 9` while **0** are actually open, "days left" clamps to 0 everywhere, and no public query filters on deadline (apply side: BUG-18, display: BUG-16). Seed with relative dates (`CURDATE() + INTERVAL n DAY`), compute an `is_open` flag server-side, count only open jobs in stats and category counts, and freeze the clock in tests. `P1`
- [ ] **NEW-108 · Measured: one anonymous `get-jobs` call returns the whole table — 219 MB at 200 k rows.** Scale probe on a scratch copy: 10 rows → 11.5 KB / 35 ms; **200,010 rows → 219.47 MB / 7,188 ms**; `keyword=Kinh` → 15.77 MB / 807 ms (20,001 rows); `workType` + `level` → 108.87 MB / 3,604 ms (100,005 rows). `EXPLAIN`: `type: ALL`, `key: NULL`, `rows: 190921`, `Using filesort` — `jobs` has only the primary key and two FK indexes; nothing serves `status`, `created_at` or `title`. Each row ships all 28 columns including the long text fields. A single unauthenticated client can exhaust bandwidth/CPU (extends BUG-09, BUG-33 with numbers). Fix: keyset pagination on `(created_at, id)`, a list DTO without long text, a hard `LIMIT` (≤ 50) enforced server-side, a composite index `(status, created_at, id)`, cached stats, and a perf test (seed 50 k rows; assert list ≤ 100 KB and ≤ 200 ms). `P1`
- [ ] **NEW-109 · `AGENTS.md`'s "run it" commands leave the front end and API unconnected.** `php -S 127.0.0.1:8081 -t server` and `npm run dev` (port 5173) both start, but the SPA calls `/server/index.php` on *its own* origin, where nothing answers; there is no `vite.config.js` and `.gitignore` line 14 ignores that filename (BUG-01). **Verified fix:** a dev proxy — with it `http://127.0.0.1:5173/server/index.php?action=get-stats` returned live JSON. The snippet is now in `AGENTS.md`. Un-ignore the config in the BUG-01 PR and add a `scripts/dev-up.sh` (container DB + seed + row-count assertions + PHP + Vite). CORS (`localhost:3000`, SEC-18) is irrelevant behind the proxy. `P1` (agent workflow) **[Helper added in the 11th pass: `scripts/dev-up.sh` + `scripts/fix-seed.py` + `scripts/vite.dev.config.js` — verified end to end (seed import with repair + row-count and Vietnamese checks, PHP API, Vite proxy, idempotent second run). Still open: un-ignore/commit the real `vite.config` (BUG-01) and call the script from a `SessionStart` hook.]**
- [ ] **NEW-110 · Correction to NEW-97: the seed defect is in the middle of rows 4–10, not at the end.** The seven short tuples carry 9 `NULL`s where the ten nullable columns `benefits … company_description` need 10, so everything after them shifts left (`company_description = 0`, `applicants = '2026-05-26'`, `deadline = 'active'`, `status = '2026-05-01 09:30:00'`). Appending a trailing `NULL` (the obvious repair) still fails with `Data truncated for column 'applicants'`. **Verified repair:** insert one `NULL` as the 21st value of rows 4–10; then `jobs` = 10, `applications` = 6, `saved_jobs` = 4, `talent_pool` = 6 (users 14, categories 16 already load). Fix `jobhot.sql` that way, with an import test that asserts those counts. `P1` **[`scripts/fix-seed.py` applies this repair on the fly; the SQL file itself is still unfixed.]**
- [ ] **NEW-111 · Oversized input on `register` returns HTTP 500 with an empty body.** `fullName` of 300 emoji (1,200 bytes) exceeds `VARCHAR(100)` under strict mode and the PDO exception escapes — the SPA expects the JSON envelope and can't show a message (same class as NEW-14, now reproduced). Related: `<script>alert(1)</script>` is stored verbatim as a name; React and the welcome email (which is `htmlspecialchars`-escaped) are safe, but admin exports and future consumers are not — validate length and character set on input, escape on output. `P2`
- [ ] **NEW-112 · Dependency drift measured (`npm outdated`) — plus the same 12 audit findings.** Installed → wanted → latest: `react`/`react-dom` 18.3.1 → 18.3.1 → 19.3.1; `vite` 6.4.2 → 6.4.6 → 8.4.0; `@vitejs/plugin-react` 4.7.0 → 4.7.0 → 6.3.0; `axios` 1.15.0 → 1.21.1; `react-router-dom` 7.14.1 → 7.18.7; `tailwindcss`/`@tailwindcss/vite` 4.2.2 → 4.3.5. `npm audit`: 1 low / 1 moderate / 10 high (unchanged, SEC-24). Apply patch/minor bumps and `npm audit fix` in their own PR; take React 19 and Vite 8 as deliberate migrations (they interact with the TS conversion and `vite-patterns`). `tokens.css` **compiles on the pinned Tailwind 4.2.2** (it emits `glass`, `focus-ring`, `bg-ember`, `rounded-control`, `font-display`), so the version is not a blocker for DES-03. `P2`
- [ ] **NEW-113 · Unknown or missing `action` on GET returns `405 "Chi ho tro POST."`** — wrong status (should be 404 for an unknown action, 400 for a missing one), the only message in the API without diacritics, and `X-Powered-By: PHP/8.3.6` is sent on every response (set `expose_php=Off`; part of SEC-18's header work). `P3`
- [ ] **NEW-114 · Small schema and URL gaps.** (a) `applications.status` is `ENUM('new','reviewing','shortlisted','rejected')` — there is no `interview`, `hired` or `withdrawn`, so the withdraw feature (§5) and a real pipeline (§9) need a schema change first. (b) `users.email` is `VARCHAR(150)` while validators accept up to 254 characters → truncation 500 (see NEW-111); widen to 254 and add a length check. (c) `get-stats.companies` is `COUNT(DISTINCT company)` over *all* jobs including closed ones (10 vs 9 active in the seed). (d) No `slug` on `jobs` — job URLs are `/jobs/12`; plan `/viec-lam/frontend-developer-12` with a redirect for SEO and sharing. (e) `document.title` is set nowhere in `src/` (0 matches), so every route shares one browser/tab/history title (QoL line "Page titles per route" is now measured). `P2`
- [ ] **NEW-115 · Oversized avatar is dropped silently and the API still says "Cập nhật thông tin thành công".** Live: an avatar of 3,000,000 characters (> the 2,800,000 cap) returned 200 and was not stored. The same code path ignores a CV above 14,000,000 characters `[code-read]`, so a user can believe a CV was uploaded and then apply without one. In the same probe a 9,000,000-character CV was **accepted and stored** (`cv_data` = 9,000,000) although PHP's `post_max_size` is 8M — JSON bodies read from `php://input` evidently bypass it here — which is the real shape of NEW-15 ("limits disagree across layers"). Return `413`/`422` with a clear message, make the client limit, server limit and DB column agree, and keep CVs out of the `users` row (SEC-12). `P2`
- [ ] **NEW-116 · Tailwind v4 auto-detects class names in every file under the project root, including Markdown and docs.** Baseline build with the dev config: CSS **43.41 kB** with `TODO.md`/`AGENTS.md`/`CLAUDE.md` and `docs/` present, **42.63 kB** with those removed (moving the three root `.md` files aside accounts for ≈ 1.2 kB; moving only `docs/` changed it by +0.4 kB the other way, i.e. noise-level — the numbers are from `vite build`, the attribution is `[verify]`). The 9th/10th-pass baseline (41.84 kB) predates the docs. Put `@source not "../docs"`, `@source not "../scripts"` and a `@source` allow-list (`index.html`, `src/**`) into `src/index.css` when DES-03 lands, so planning files and design frames can never leak classes into the shipped CSS, and track CSS size in the PR budget. `P3`

### 3k-B. Verified correct in this pass (don't re-investigate)
- **No mass assignment on `register` or `update-profile`.** `register` with `role: "admin"`, `status: "suspended"` and `id: 1` created ordinary `user` rows; `update-profile` writes a fixed whitelist of columns (`full_name, phone, dob, gender, address, position, experience, skills, industry, bio, email, avatar, cv_*`) — the column names in the dynamic `UPDATE` come from that list, not from the request.
- Server-side password minimum (8) is enforced; email is trimmed; the duplicate-email check and login are **case-insensitive** (`CASE1@X.COM` → 409 after `case1@x.com`).
- The welcome email HTML-escapes the name (`htmlspecialchars`), so a markup-bearing name does not reach the email body as markup.
- SEC-05 and BUG-18 reproduce exactly as written (see annotations).
- With the repaired seed: users 14, categories 16, jobs 10, applications 6, saved_jobs 4, talent_pool 6; Vietnamese strings round-trip when imported with `--default-character-set=utf8mb4` and `SET NAMES utf8mb4`.
- A Vite dev proxy (`/server` → `http://127.0.0.1:8081`, path rewritten) makes the existing front end talk to the existing API unchanged.

### 3k-C. Practice notes picked up
- **Measure before assuming.** Four of this pass's findings (NEW-106, 108, 110, 115) were invisible in a code read; add "run the probe" tasks to the gate: a Vietnamese-search fixture suite, a 50 k-row list-size budget, and a seed-import check.
- **Seeds must not rot.** Use relative dates and freeze the clock in tests (NEW-107).
- **One command to a working dev stack** (`scripts/dev-up.sh`): DB container + seed + assertions + API + Vite proxy; document it in `AGENTS.md` and call it from the `SessionStart` hook (NEW-109).
- **Silent success is a bug.** Any server-side truncation, drop or ignore must be an explicit 4xx with a message the UI can show (NEW-111, NEW-115).
- Record the exact command next to every measured number in the PR (as done above).

---

## 3l. 🆕 Twelfth-pass findings (probed the running stack — 2026-11-28)

Method: new archive `jobhot-project.zip` (+ a standalone `TODO.md` identical to the one inside it). Application code (`src/`, `server/`) is **byte-identical** to the previous code archive; only `TODO.md`, `AGENTS.md`, `CLAUDE.md`, `scripts/check-agent-skills.sh` changed and `scripts/dev-up.sh`, `fix-seed.py`, `vite.dev.config.js` were added. The sandbox had no PHP or MariaDB, so this pass installed them (`apt`: php 8.3.6, MariaDB 10.11.14), imported the repaired seed (users 14, jobs 10, applications 6) and ran **~60 real requests** against `php -S` on `:8081`, including destructive admin calls on a scratch DB that was reset afterwards. Each finding below was checked against this file first (`grep`) and only added if absent; ✅ marks items whose evidence is a live run. New helpers: `scripts/bootstrap-container.sh`, `scripts/reset-db.sh`, `scripts/probe_api.py` (see §3l-F).

### 3l-A. Bugs, security and edge cases (live evidence)

- [ ] **NEW-117 · Every admin write endpoint reports success for things that did not happen.** ✅ `admin-delete-user` with a non-existent id → `200 "Đã xóa người dùng."`; same for `admin-delete-job` (id 99999 → `"Đã xóa bài đăng."`), `admin-delete-category`, `admin-update-category` and `admin-update-job`. No statement checks the affected-row count, so a mistyped/stale id, a race with another admin, or a protected row all look like success. In the admin UI this shows up as a green toast ("🗑️ Đã xóa người dùng", "🔒 Đã khóa tài khoản") followed by `load()` re-fetching the list with the row still there; the status toggle also flips the badge optimistically (`Dashboard.jsx:254`) and snaps back after the refetch — confusing for the admin and misleading in any audit trail. Fix: use the affected-row count (`ExecuteDeleteAsync` / `ExecuteUpdateAsync` in EF Core) → `404` for a missing id, `409`/`403` with a reason for a protected row; drop the optimistic flip at `Dashboard.jsx:254` and show the toast from the server's real result. Extends NEW-111/NEW-115 ("silent success is a bug"). `[.NET]` `P1`
- [ ] **NEW-118 · Admin accounts cannot be suspended, demoted, re-emailed or deleted through the API — and the API says it worked.** ✅ Both `admin-update-user` and `admin-delete-user` end in `WHERE id = ? AND role != 'admin'`. Live: `admin-update-user {"id":1,"status":"suspended"}` → `200 "Cập nhật người dùng thành công."`, row unchanged (`role=admin, status=active`); same for a role change and an email change; `admin-delete-user {"id":1}` → 200, row still present. Effect: if an admin account is compromised (SEC-01 makes that trivial) or someone leaves, the only remedy is hand-written SQL. There is also no "at least one active admin" invariant anywhere (self-lock-out protection exists only by accident, via this guard). Fix: explicit policy — a *super-admin* may suspend/demote/delete other admins, an admin may not change their own role/status, a transactional check keeps ≥ 1 active admin, every change goes to the audit log (SEC-19), refusals return `403`/`409` with a reason; add a break-glass CLI (NEW-128). `[.NET]` `P1`
- [ ] **NEW-119 · `admin-add-category` reports every database error as "Danh mục đã tồn tại" (409); `admin-update-category` returns an empty 500 on the same input.** ✅ `categories.name` is `VARCHAR(100)`, `icon` is `VARCHAR(10)`. A *new* name `Z1` with a 50-emoji icon, and a 300-character name, both return `409 "Danh mục đã tồn tại."` (the `catch (PDOException)` at index.php:829 swallows all errors); `admin-update-category` with the 50-emoji icon returns `500` with no body. Also, multi-code-point emoji (ZWJ sequences, flags) can exceed 10 characters even when they look like one icon — one more reason to store icon *keys* (DES-04, §10). Fix: catch only the unique-key violation (errno 1062 / SQLSTATE 23000), validate lengths first, return `422` field errors. `[.NET]` `P2`
- [ ] **NEW-120 · The password policy accepts `password`, `12345678`, `aaaaaaaa` and eight spaces.** ✅ All four registered with `200` (the only server rule is length ≥ 8). Measured evidence for BUG-24. Fix: length by Unicode code points (min 8–12, max 64–128), reject whitespace-only, reject the top-N common/breached passwords (HIBP k-anonymity range API or a bundled list), no composition rules; mirror the rule set in the TS form schema from one source. `[.NET]` `P1`
- [ ] **NEW-121 · More inputs return an empty-body 500 (extends NEW-111/NEW-14) and one accepts nonsense.** ✅ `submit-rating` with a 100,000-character `comment` → 500; `update-profile` with `dob:"abc"` → 500 and with a 50-character `phone` → 500; `dob:"2999-01-01"` is **accepted** (future date; no minimum age). Fix: one validation layer (FluentValidation) with limits equal to the DB columns, `422` ProblemDetails with per-field errors, shared with the TS form schemas. `[.NET]` `P2`
- [ ] **NEW-122 · Timers are fire-and-forget, so they act on screens the user has already left.** Seven timer sites, only `ForgotPassword` clears its timer: (a) `JobDetail.jsx:137,142` redirects to `/` two seconds after *any* load failure — a click on another link or the Back button within 2 s is overridden, and a transient network error costs the user the page (replace with an inline error + "Thử lại" button, no auto-redirect); (b) `Dashboard.jsx:597` `toast()` sets a fresh message but every call's `setTimeout(() => setToastMsg(''), 3000)` still fires, so a second toast raised within 3 s is erased early by the first one's timer; (c) `UserProfileModal.jsx:131-135` calls `window.location.reload()` 1.5 s after a save even if the modal was closed meanwhile (BUG-21); (d) `Employer.jsx:688` `setSaved(false)` after unmount. Fix: a `useTimeout`/toast-manager hook with cleanup, TanStack Query error states; add fake-timer tests. `P2`
- [ ] **NEW-123 · `get-job` parses the id loosely.** ✅ `id=1.5` and `id=1;DROP` both return job 1 (PHP `(int)` cast) while `abc` and `0` give 400 and `-1` / a 20-digit number give 404. Not injection (prepared statements) but it makes many URLs serve the same page (SEO duplicates) and hides client bugs. Fix: route constraint `{id:int}` / `int.TryParse`, canonical redirects, 404 for anything else. `P3`
- [ ] **NEW-124 · Vietnamese text typed in decomposed Unicode (NFD) is not found by search and is stored as typed.** ✅ The same phrase `Trưởng Phòng Đào Tạo` returns **1** result in precomposed form (NFC, 20 chars) and **0** in decomposed form (NFD, 26 chars). `register` with the NFD name `Nguyễn Văn Ơn` stored it as-is: 17 code points / 21 bytes instead of 13 — it also eats the 100-character `VARCHAR` budget faster, sorts and compares differently from the NFC copy, and defeats duplicate detection. NFD arrives from macOS/iOS keyboards in some apps, copy-paste out of PDFs/Word, and some Telex/VNI input tools. Collation does not fix this (NEW-106 is a different problem). Fix: normalise **every incoming string to NFC** (`string.Normalize(NormalizationForm.FormC)` in a model binder / FluentValidation pre-step; `String.prototype.normalize('NFC')` in the TS client), normalise the search term *and* store/index an NFC + diacritic-folded copy, and migrate existing rows (`UPDATE … SET col = <NFC>` in a data migration). Add the shared corpus test (NEW-130). `[.NET]` `P1`

### 3l-B. Features to add (not in §5 yet)

- [ ] **NEW-125 · Deadline reminders** — email/in-app notice 3 days and 1 day before a *saved* job's deadline, and nudge on an application stuck in `new` for N days (employer side). Needs notification preferences and a decision on the deadline instant (end of day, `Asia/Ho_Chi_Minh` — BUG-16). `P3`
- [ ] **NEW-126 · Employer verification + badge.** Optional business registration / tax code (mã số thuế) and company-email-domain check; verified employers show a "Đã xác minh" badge and their jobs skip manual moderation, unverified ones go through the moderation queue (§5). Today `register` lets anyone become an employer with any company name (BUG-40/NEW-53). `P2`
- [ ] **NEW-127 · Posting-fraud screening `[idea — validate need first]`.** Heuristics on new/edited jobs (asks the applicant to pay a fee/deposit, contact only via a personal messaging handle, salary far outside the level's range) send the job to the moderation queue and surface the existing "report job" flag. Cheap rules first; no ML. `P3`
- [ ] **NEW-128 · Break-glass admin CLI** — `dotnet run --project Api -- admin create|reset-password|suspend <email>` (local/ops only, writes the audit log), so a compromised or lost admin account can be handled without SQL (NEW-118) and the first admin never comes from the seed (SEC-21). `P2`

### 3l-C. Quality-of-life

- [ ] **NEW-129 · Recent searches + "clear all".** Persist the last 5 keyword/location pairs (per user when signed in, `localStorage` otherwise) and offer them under the Hero/search input and in the mobile filter sheet; one tap re-runs the search (state lives in the URL — BUG-10). `P3`

### 3l-D. Practices to adopt

- [ ] **NEW-130 · One shared Vietnamese test corpus.** A single fixture file (NFC and NFD forms of the same words, `đ/Đ`, ALL-CAPS with stacked diacritics `ĐÀO TẠO`, ASCII-typed fallbacks `dao tao`, emoji incl. ZWJ sequences, zero-width characters, 100-code-point names, right-to-left override) consumed by the Vitest unit tests, the .NET integration tests and a DB-collation test; plus a property-style test "search(normalise(x, any form)) returns the same ids". Covers NEW-106, NEW-124, NEW-111. `P2`
- [ ] **NEW-131 · A generic "success means rows changed" contract test.** For every state-changing endpoint: a non-existent id → `404`, a forbidden target → `403`/`409`, a valid call → exactly the expected row count (EF `SaveChanges` result / `ExecuteUpdateAsync` return value asserted). Would have caught NEW-117/118/119 on day one. `[.NET]` `P2`
- [ ] **NEW-132 · Turn this pass's probes into the golden contract suite for the PHP → .NET cutover** (§9 step 1). The commands in §3l-F run against the PHP build now and against the .NET build later with the same expectations, **except** the forged-token cases, which must flip from "accepted" to `401`. Run `bash scripts/reset-db.sh` first and after; keep the expected status/body shape in a table in the repo. `P2`

### 3l-E. Verified correct in this pass (don't re-investigate)

- **Responses and headers.** Every response is `application/json; charset=utf-8`; the CORS header is a single fixed origin (no wildcard); `OPTIONS` returns 200 with `POST, GET, OPTIONS`. (`X-Powered-By` exposure and the missing `Max-Age` are already tracked.)
- **Auth edge cases.** No token, `a.b.c` and `notajwt` → `401`; a valid-shaped token for a non-existent user id → `404 "Không tìm thấy thông tin người dùng."` (the forged-admin problem itself is SEC-01).
- **Body parsing.** `{bad`, `"str"` and `null` → `400 "Body JSON không hợp lệ."`; `[]` → `400 "Vui lòng nhập đủ thông tin."`.
- **Validation that works:** rating outside 1–5 / non-numeric / missing → `400`; `register` rejects a blank name, an invalid email and an email containing a zero-width character.
- **NEW-01 reproduced with numbers:** `login` for an existing email takes ~0.25 s (bcrypt) on all three tries, for an unknown email 0.00 s.
- **NEW-11 reproduced:** `forgot-password` for an existing email returns **500** `"Không thể gửi email. Thử lại sau."` when SMTP is unreachable; for an unknown email **200** with the generic message.
- **Foreign keys behave as NEW-16/NEW-21 describe:** deleting employer id 4 left its **7** jobs `active` with `employer_id = NULL`; deleting category 6 set `category_id = NULL` on its job; users 14 → 13, categories 16 → 15, jobs and applications unchanged.
- **`get-job` id handling:** `abc`, `0` → 400; `-1`, `99999999999999999999` → 404 (the loose cases are NEW-123).

### 3l-F. Reproduce it (all commands local; destructive ones change the scratch DB — reset afterwards)

```bash
bash scripts/bootstrap-container.sh          # bare Debian/Ubuntu container: installs php + MariaDB, starts MariaDB without systemd
bash scripts/reset-db.sh                     # drop + re-import the seed through fix-seed.py, asserts 14/10/6 + Vietnamese round-trip
php -S 127.0.0.1:8081 -t server &            # API (or: bash scripts/dev-up.sh for API + Vite)
python3 scripts/probe_api.py admin-delete-user --json '{"id":99999}' --as admin          # NEW-117  -> 200 "Đã xóa người dùng."
python3 scripts/probe_api.py admin-update-user --json '{"id":1,"status":"suspended"}' --as admin   # NEW-118 -> 200, status unchanged
python3 scripts/probe_api.py admin-add-category --json '{"name":"Z1","icon":"😀😀😀😀😀😀😀😀😀😀😀"}' --as admin   # NEW-119 -> 409
python3 scripts/probe_api.py register --json '{"fullName":"P","email":"pw1@x.vn","password":"        "}'   # NEW-120 -> 200
python3 scripts/probe_api.py get-job --qs '&id=1.5' --max 80                              # NEW-123 -> 200 (job 1)
bash scripts/reset-db.sh
```
(`probe_api.py --as admin` forges an unsigned token — it works only because of SEC-01 and the script refuses any non-localhost URL. The NFC/NFD check is in §3l-A NEW-124: build both forms with `unicodedata.normalize` and call `get-jobs&keyword=…`.)

### 3l-G. Practice notes picked up

- **A tool error can hide executed side effects.** One probe batch here returned "output was not valid UTF-8" (a `cut -c` in the pipeline split a Vietnamese character) *after* the destructive admin calls had already run. After any such error: assume the command ran, `bash scripts/reset-db.sh`, redo it with Python-side printing.
- **"200 + success message" is not evidence.** Every claim above was confirmed by re-reading the row afterwards (`select … from jobhot.users`), because the API's own message was wrong (NEW-117/118). Assert on state, not on the response text.
- **Reuse the helpers instead of writing throw-away probes**: `scripts/probe_api.py` + `scripts/reset-db.sh` make a scan reproducible in minutes and keep the forged-token mode pinned to localhost.

---

## 4. 🧩 Niche & edge cases to handle

**Auth & accounts**
- [ ] Email case/whitespace normalisation (store lower-cased canonical email; `User@x.com` vs `user@x.com`).
- [ ] Unicode/IDN emails, very long inputs, passwords > 72 bytes (bcrypt truncation) — set explicit max length.
- [ ] Two tabs: logging out/in as a different role in one tab while another still shows the old role (use `storage` event / `BroadcastChannel`).
- [ ] Token expires while a form is open (don't lose the user's typed data; show "session expired, log in again" and resume).
- [ ] OTP: resend spamming, paste a 6-digit code into the first box, expired-but-correct code message, clock skew (server uses UTC for `expires_at` but local time for `created_at`).
- [ ] Suspended user clicks a saved link; deleted user's stale token; admin demoted while logged in.
- [ ] Account deletion: what happens to their applications, saved jobs, and (for employers) their jobs and applicants' data.
- [ ] Same person registering as seeker and employer with one email.

**Jobs**
- [ ] Deadline in the past / today / null (null currently shows 0 days and never expires).
- [ ] Job closed or deleted while the user is on its page or has it saved/applied (saved list shows stale entries; apply returns 404).
- [ ] Salary is free-text `VARCHAR` (`"Thoả thuận"`, `"10-15 triệu"`, `"$1000"`) — can't be filtered or sorted; need structured `salary_min/max/currency/negotiable`.
- [ ] Very long titles/descriptions in cards; descriptions with newlines (the UI splits requirements/benefits by `\n`) and pasted rich text.
- [ ] Logo URL broken/hotlinked (`jobs.logo` is a 500-char URL) → fallback to initials (currently `job.company.charAt(0)` in `JobCard`; make sure the fallback also handles empty strings and non-Latin first characters).
- [ ] Location variants: "Hà Nội" vs "Ha Noi" vs "TP. Hồ Chí Minh" vs "Hồ Chí Minh"; remote/hybrid; multiple locations. Use diacritic-insensitive search on MariaDB (an accent-insensitive `utf8mb4_unicode_ci`-family collation on the searched columns; test Vietnamese diacritics explicitly, including `đ/Đ`, and decide on a normalised search column if the collation isn't enough).
- [ ] Search: empty results, special characters, `%`/`_`, very long queries, rapid typing (debounce + cancel).
- [ ] Duplicate job postings from the same employer; reposting an expired job.
- [ ] Many applicants (thousands) → pagination for employer applicants.

**Files**
- [ ] CV: wrong type renamed to `.pdf`, password-protected PDF, huge file, same-named files, non-UTF-8 filenames, PHP `post_max_size`/`upload_max_filesize` silently rejecting (with `error_reporting(0)` the user just sees a generic failure).
- [ ] Avatar: animated GIF, SVG (script risk), EXIF-rotated phone photos, 2 MB client limit vs 2.8M-char server limit mismatch (server **silently drops** an oversize avatar instead of erroring — index.php:489, 712).

**Time, locale, devices**
- [ ] Time zone: store UTC, display in `Asia/Ho_Chi_Minh`; DST-free but servers/clients may differ.
- [ ] Number/currency/date formatting via `Intl` (vi-VN) — currently ad-hoc.
- [ ] Slow/offline network: loading, retry, timeouts, error states on every fetch (many `catch { }` blocks swallow errors silently).
- [ ] Mobile: admin Dashboard uses a fixed 224px sidebar and the Employer area a `100vh` / `overflow: hidden` flex layout — both are unusable on phones; sticky headers vs mobile keyboards; safe-area insets.
- [ ] Browser back/forward after applying/saving; refresh on `/jobs/:id`; deep links with filters; shareable URLs.
- [ ] Screen readers / keyboard-only (see §7), reduced motion, high-contrast, 200% zoom.
- [ ] JS disabled / crawlers: SPA shell is empty (no SSR/prerender) → poor SEO for job pages (see §5).

**Added in the fifth pass**
- [ ] Wrong-typed or oversized JSON bodies (`{"email":[]}`, 20 MB string) on every endpoint → clean 400/413, never an empty 500 (NEW-43).
- [ ] Employer registers without a company name, logs in, opens "Thông tin công ty": the form must say what is missing instead of looking like a loaded-but-empty profile (NEW-50, NEW-53).
- [ ] Job whose `deadline` has passed but `status` is still `active`: shown as "Đang tuyển" in admin and still applyable until an expiry job exists (§5 "Job expiry automation").
- [ ] Two emails that differ only by case/accents (`User@x.com` vs `user@x.com`) — behaviour depends on the table collation (NEW-45); decide and test.
- [ ] Avatar that can't be decoded (HEIC/corrupt) or has transparency (NEW-54).
- [ ] Admin opens a stale tab, edits a user/job that another admin already deleted or changed → clear "already changed" message (needs `If-Match`/version or `updated_at`).
- [ ] Browser autofill / password managers on the register and reset forms (only 9 `autoComplete` attributes exist; `new-password` vs `current-password` must be correct).

**Added in the tenth pass**
- [ ] A fresh `git clone` + the documented seed import gives an almost-empty database (0 jobs) unless the `jobhot.sql` fixes above are applied first (NEW-97) — every edge case below assumes a *correctly imported* seed.
- [ ] Importing the seed with a client whose default charset isn't already `utf8mb4` corrupts Vietnamese text on disk, not just on screen (NEW-98) — re-import rather than patch the display.
- [ ] Re-running the seed against an already-seeded DB fails outright instead of upgrading (NEW-100).

---

## 5. ✨ Features to add

### Core product gaps (make the existing UI real)
- [ ] **Employer job management backed by the API** — create / edit / close / reopen / delete own jobs, draft → `pending` → `active` moderation flow, per-job applicant counts. `P0`
- [ ] **Applicant management** — list applicants per job, change status (`new → reviewing → shortlisted → rejected`), notes, filter/sort, bulk actions, **download CV**, email the candidate from the app. `P0`
- [ ] **Applicant side of status** — seeker sees status changes in "Đã ứng tuyển", gets email/in-app notification, can **withdraw** an application. `P1`
- [ ] **Apply flow** — choose CV (or upload), optional cover letter, confirmation screen; block applying without a profile/CV if the job requires one. `P1`
- [ ] **Email verification on sign-up** + "resend verification". `P1`
- [ ] **Account settings** — change password, change email (verified), delete account, download my data, sessions list / "log out everywhere". `P1`
- [ ] **Public browsing** — public `/jobs` with pagination, sorting (newest / salary / deadline), result counts; job detail pages open to guests. `P1`
- [ ] **Structured search** — salary range, remote/hybrid, experience, posted-within, company, multi-select filters, accent-insensitive full-text search, suggestions/autocomplete. `P1`
- [ ] **Company pages** — public profile (logo, description, size, website, open jobs), logo upload. `P2`
- [ ] **Admin moderation** — approve/reject with reason, reports/flags on jobs, bulk actions, audit log, user search, CSV export, basic analytics (sign-ups, applications/day, top categories). `P2`
- [ ] **Soft-delete / archive for jobs and accounts** that preserves applications and applicant history (NEW-31, NEW-16), with a visible "this job is closed" state for applicants. `P1`
- [ ] **Global session handling** — silent token refresh, "your session expired" prompt that returns the user to where they were (NEW-33). `P1`
- [ ] **Job expiry automation** — scheduled job closes expired postings and cleans expired OTPs/tokens. `P1`
- [ ] **Real talent search (optional)** — only for seekers who opt in ("open to work"), employer-side filters, contact via platform. Otherwise drop `talent_pool`. `P3`

### Growth / engagement
- [ ] Job alerts & saved searches (email digest), "similar jobs", recently viewed. `P2`
- [ ] In-app notification centre + email templates (welcome, application received, status changed, job approved/rejected). `P2`
- [ ] Share job (copy link / Zalo / Facebook / LinkedIn), print-friendly job page. `P3`
- [ ] Social sign-in (Google, optionally Zalo/Facebook); optional 2FA (mandatory for admin). `P2`
- [ ] CV builder or multi-CV library; profile completeness meter. `P3`
- [ ] Employer plans/featured listings/payment (VNPay/MoMo/Stripe) if monetising. `P3`
- [ ] Messaging between employer and candidate. `P3`
- [ ] Display site ratings/testimonials properly (currently collected, never shown). `P3`

### Platform / SEO
- [ ] **SEO for job pages** — SPA currently ships an empty shell. Add per-page `<title>`/meta/OG tags, `JobPosting` JSON-LD, sitemap.xml, canonical URLs; consider SSR/prerender (e.g. a small Node/.NET prerender step or moving the public pages to an SSR-capable setup) while keeping Vite + Tailwind. `P1`
- [ ] i18n (vi default, en optional) with `react-i18next`; back-end error codes instead of translated strings. `P2`
- [ ] PWA (manifest with real icons, offline shell), push/web notifications. `P3`
- [ ] Dark mode (comes naturally with the design tokens in §10). `P3`

**Added in the fifth pass**
- [ ] Admin: reject-with-reason + email to the employer, "reopen" as a separate action (NEW-52); optimistic lock/version on edits.
- [ ] Employer onboarding checklist (company profile → first job → review applicants) shown until complete; block posting until the company profile is complete (NEW-53).
- [ ] Admin tables: remember search/filter/sort in the URL, sortable columns, sticky header, row count, empty-state vs error-state (NEW-48).
- [ ] Employer job list: show real posted date / work type / category from the API and keep the edit form's pre-fill honest (NEW-49).

**Added in the tenth pass**
- [ ] A seed/fixture CI job: spin up MariaDB, import `jobhot.sql`, assert non-zero row counts per table, fail the build otherwise (NEW-97, NEW-100).
- [ ] Scheduled cleanup of expired/used `otp_tokens` rows (NEW-101).

---

## 6. 🛠️ Quality-of-life improvements

**Front end**
- [ ] Replace `alert()` (Register) with inline errors/toasts; one toast system (currently Dashboard has a private one).
- [ ] Distinct **error / empty / loading** components with a retry button, used by every list (NEW-34); active-filter chips with a one-click "clear all" (NEW-35).
- [ ] One `siteConfig` module for contact email/phone, brand name, year, social links (NEW-40) instead of copies in `Footer`/`Contact`/`Landing`/`About`.
- [ ] Skeleton loaders instead of "Đang tải…" text; consistent empty/error states with retry buttons.
- [ ] Debounced live search; keep filters in the URL (`?q=&location=&type=`) so refresh/back/share works; "clear all filters" chip row.
- [ ] Preserve scroll position when returning from a job page; infinite scroll or numbered pagination.
- [ ] Show "Applied ✓" / "Saved ♥" state on cards, and "new"/"expiring soon" badges computed server-side.
- [ ] OTP input: paste support, auto-submit on 6th digit, countdown for resend (exists), clear error on edit.
- [ ] Password fields: consistent show/hide control, caps-lock hint, strength meter on reset page too.
- [ ] Confirmation dialogs (focus-trapped, `Esc` closes) for destructive admin/employer actions; undo toast where possible.
- [ ] Form autosave for the job-posting form and profile; unsaved-changes warning.
- [ ] Page titles per route, favicon/touch icons, real 404 and error pages.
- [ ] Copy-to-clipboard buttons (email, job link); `mailto:`/`tel:` links where appropriate.
- [ ] Keyboard shortcuts for admin tables (`/` to search, `j/k` navigation) — low priority.

**Developer experience**
- [ ] `npm run dev` that starts the front end + proxy with one command; `docker compose up` for API + MariaDB + mail catcher (MailHog/Mailpit) so OTP emails can be tested without Gmail.
- [ ] Seed command that creates demo data and a throw-away admin with a generated password.
- [ ] README with setup, env vars, architecture diagram, API docs link.
- [ ] Remove the 19 `console.log/error` calls from production paths; use a logger wrapper.
- [ ] Split giant files: `Employer.jsx` (861 lines) and `Dashboard.jsx` (641 lines) each contain 6-10 components plus inline `style={{…}}` objects; `ForgotPassword`, `Register`, `JobDetail` are 400+ lines. Move to `features/<area>/…`.
- [ ] De-duplicate helpers that are copy-pasted: `Spinner`, eye icons, `ServerErrorBox`, input class helpers (Login/Register/ForgotPassword), `Modal`/`Toast`, `getInitials`, `AVATAR_COLORS`, `formatDate`, `getDaysLeft` (Dashboard/Employer/JobDetail).
- [ ] Mixed styling: Login/Home use Tailwind, Dashboard/Employer (~1,500 lines combined) are mostly inline style objects plus an injected `<style>` tag — unify on Tailwind (part of §10).

**Added in the fifth pass (quality of life)**
- [ ] One toast system with a queue, `role="status"`/`aria-live`, pause-on-hover and no timer race (NEW-55) — replaces the private `Toast` in `Dashboard.jsx` and `alert()` in `Register`.
- [ ] One `Modal`/`ConfirmDialog` with focus trap, `Esc`, `role="dialog"`, `aria-modal`, return-focus; the admin, employer, home and login modals are four separate implementations today.
- [ ] Replace the demo-labelled UI text in production screens (NEW-51) with real states or hide the feature behind a flag.
- [ ] `clearSession()` helper (NEW-56) and a `useRequireRole('admin')` hook instead of reading `localStorage.role` in route guards.

**Added in the tenth pass**
- [ ] A one-command local dev setup (`docker compose up` or a documented script) that installs PHP + MariaDB, imports a *fixed* seed with `SET NAMES utf8mb4`, and starts both servers — so no developer has to rediscover NEW-97/NEW-98 by hand.

---

## 7. 📏 Practices to adopt

**Repo & workflow**
- [ ] Monorepo layout: `apps/web` (Vite) · `apps/api` (.NET) · `docs/` · `docker/`; or two repos with a shared OpenAPI contract.
- [ ] Git: Conventional Commits, PR template, protected `main`, squash merges; scan history for the leaked secrets (SEC-03) and purge/rotate.
- [ ] `.editorconfig`, `.gitattributes`, `.nvmrc`/`global.json` to pin Node/.NET versions.
- [ ] **Reproduce-first rule:** every `[verify]` item gets a failing test or a written manual repro *before* it is fixed; keep the repro in the PR.
- [ ] Replace `error_reporting(0)` style "hide everything" with logged errors (file/stdout) and a global exception handler — on the PHP side now, and as ProblemDetails + Serilog in .NET.
- [ ] Husky + lint-staged (ESLint, Prettier, `tsc --noEmit`, `dotnet format`).
- [ ] CI (GitHub Actions): install → typecheck → lint → unit tests → build → `dotnet test` → Docker build; cache npm/NuGet; upload coverage; secret scanning; Dependabot.
- [ ] Environments: `.env.example`, `VITE_*` for public config only; secrets via env/Key Vault/user-secrets; separate dev/staging/prod configs.

**Front end**
- [ ] Central API client (typed, interceptors for auth header, 401 → refresh/logout, error normalisation, timeout/abort).
- [ ] **TanStack Query** for server state (cache, retries, dedupe, optimistic updates) instead of hand-rolled `useEffect` fetches.
- [ ] **react-hook-form + zod** for forms (share schemas with API contracts).
- [ ] Route-level code splitting (`React.lazy` + `Suspense`) — `routes/index.jsx` currently imports every page eagerly; add an `ErrorBoundary` and a root-level error page.
- [ ] Auth state via context + `/api/me`; route guards that validate expiry, not just "a token exists in localStorage".
- [ ] Accessibility: only 1 `aria-*`/`role` attribute exists in the codebase. Use semantic elements (the job card is a clickable `<div>` — make it a link), label every input (`htmlFor`/`id`), focus management in modals (focus trap, `Esc`, return focus), visible focus rings, colour-contrast checks, `alt` text strategy, `prefers-reduced-motion`. Add `eslint-plugin-jsx-a11y` and axe in tests. Target WCAG 2.2 AA.
- [ ] Performance budget: Lighthouse CI, bundle analyser, image optimisation (avatars/logos), lazy images, `loading="lazy"`.
- [ ] Testing pyramid: Vitest + React Testing Library (components/hooks), MSW for API mocks, Playwright for e2e (login, search, apply, employer post/approve flow).

**Back end (.NET)**
- [ ] Clean layering (Api / Application / Domain / Infrastructure) or vertical slices; thin controllers/endpoints.
- [ ] Options pattern + validation on startup for config; no secrets in `appsettings.json`.
- [ ] FluentValidation (or DataAnnotations) for every request DTO; never bind entities directly.
- [ ] ProblemDetails everywhere, correlation IDs, structured logging (Serilog), health checks (`/health/live`, `/health/ready`), OpenTelemetry traces/metrics.
- [ ] EF Core migrations only (no hand-edited schema), `AsNoTracking` for reads, pagination everywhere, explicit indexes, soft-delete where audit matters.
- [ ] Tests: xUnit + `WebApplicationFactory` integration tests + Testcontainers for the real DB; contract tests against the OpenAPI spec.
- [ ] Background work via `IHostedService`/Hangfire/Quartz (emails, expiry, cleanup); outbox pattern for emails.
- [ ] API versioning (`/api/v1`), OpenAPI document published as a build artefact; front-end types generated from it.

**Added in the fifth pass (practices)**
- [ ] **Data-fetching hook before refactors:** introduce `useApiQuery`/TanStack Query so loading/error/empty/retry are handled once (fixes the whole NEW-48 family).
- [ ] **One DTO + mapper per entity** (`Job`, `Category`, `Application`, `User`) generated from OpenAPI; forbid ad-hoc field names such as `posted`/`type` (NEW-49) via typed props.
- [ ] **Schema review checklist** for every migration: collation declared, status defaults safe (NEW-44), idempotent seeds (NEW-45), indexes (BUG-41).
- [ ] **Failure-mode tests:** for every list/form component add a test for "request rejects", "non-JSON body", "401" and "empty list" — the admin and employer dashboards currently have none of these paths.
- [ ] **Delete demo/placeholder code paths** (fake CV link, fake save delay, fake talent search) or mark them with a visible feature flag so they can't ship to users by accident.

**Added in the tenth pass (practices)**
- [ ] **Run it, don't just read it:** three findings (NEW-97, NEW-98, NEW-104) were invisible to code reading and appeared only when the SQL was imported and the linter executed. Every agent's first session boots the stack once (§A.5).
- [ ] **Treat the seed file as a deliverable:** CI imports it into a throwaway MariaDB container, asserts per-table row counts and a Vietnamese round-trip (`Công nghệ thông tin` stored as the correct bytes), and fails otherwise (NEW-97/98/100).
- [ ] **Commit the measured baselines** (ESLint counts per rule, bundle sizes, `npm audit` counts) with the config that produced them, so gates can be "no new problems" from day one (NEW-104).
- [ ] **Mark estimates as estimates:** a number written into this file without a command that reproduces it (e.g. the earlier "138") must be tagged `[estimate]` until measured.

---

## 8. 🔷 Convert the front end from JavaScript to TypeScript (keep Vite + Tailwind CSS)

**Skill gates:** `coding-standards`, `react-patterns`, `frontend-patterns`, `vite-patterns`, `react-testing` (§A). Do it **incrementally** so the app keeps working: allow JS and TS side by side, then tighten.

**Setup**
- [ ] Add `typescript`, `@types/react`, `@types/react-dom`, `typescript-eslint`, `eslint`, `prettier`, `eslint-plugin-react-hooks`, `eslint-plugin-jsx-a11y`.
- [ ] Create `tsconfig.json` (+ `tsconfig.app.json`, `tsconfig.node.json` as in the Vite React-TS template): `"strict": true`, `"noUncheckedIndexedAccess": true`, `"allowJs": true` + `"checkJs": false` **temporarily**, path alias `@/* → src/*`.
- [ ] Rename `vite.config.js` → `vite.config.ts` (and un-ignore it — BUG-01); add dev proxy `/api → http://localhost:<api-port>`; add `vite-tsconfig-paths` or `resolve.alias`.
- [ ] Add `src/vite-env.d.ts` + typed `ImportMetaEnv` (`VITE_API_URL`, …).
- [ ] Rename `index.html` script to `/src/main.tsx`; add `typecheck` (`tsc -b --noEmit`), `lint`, `format`, `test` npm scripts. Keep Tailwind v4 via `@tailwindcss/vite` as is.

**Contract-first typing**
- [ ] Generate API types from the .NET OpenAPI document (`openapi-typescript` + `openapi-fetch`, or NSwag/Orval) so front-end and back-end can't drift. Until the .NET API exists, hand-write DTOs in `src/types/api.ts` for the current PHP responses (`Job`, `Category`, `User`, `Application`, `ApiResponse<T>` = `{ success, message, data }`).
- [ ] Define shared union types instead of free strings: `Role = 'user' | 'employer' | 'admin'`, `JobStatus = 'pending' | 'active' | 'closed'`, `ApplicationStatus = 'new' | 'reviewing' | 'shortlisted' | 'rejected'`, `WorkType`, `Level`.
- [ ] Use `zod` schemas for form validation and (optionally) runtime-validating API responses; infer TS types from them.

**Conversion order (smallest/leaf first → biggest last)**
1. [ ] Infrastructure: `main`, `App`, `routes/*` (3 small guards), the new API client, `AuthContext`, `storage` helper.
2. [ ] Shared UI: extract & type `Spinner`, `Modal`, `Toast`, `Input`, `Button`, `Avatar`, `Badge`, `EmptyState` (these exist as copy-pasted fragments today).
3. [ ] `components/Home/*` (10 files, ≤ 315 lines each): `Footer`, `LoginModal`, `JobCard`, `Hero`, `Sidebar`, `JobList`, `SavedJobsModal`, `AppliedJobsModal`, `Header`, `UserProfileModal`.
4. [ ] Small pages: `About`, `Home`, `Landing`, `Contact`, `Login`.
5. [ ] Forms: `Register` (434 lines), `ForgotPassword` (461 lines) → convert to `react-hook-form` + `zod` while typing.
6. [ ] `JobDetail` (410 lines).
7. [ ] Big dashboards last, **split first, then convert**: `Employer.jsx` (861 lines) and `Dashboard.jsx` (641 lines) → `features/employer/*` and `features/admin/*`.
8. [ ] Flip on `"checkJs"`/remove `allowJs`, delete leftover `.jsx`, enforce `@typescript-eslint/no-explicit-any` and `no-floating-promises` as errors.

**Definition of done**
- [ ] `tsc --noEmit` passes with `strict`; zero `any` outside explicitly-justified spots; no `// @ts-ignore` (use `@ts-expect-error` with a reason).
- [ ] No `.js`/`.jsx` source files left; CI blocks on typecheck + lint.

---

## 9. 🟣 Migrate the back end from PHP to .NET

**Target stack (suggested — confirm versions at project start)**
- Latest **LTS .NET** (verify the current LTS at project start) + ASP.NET Core Web API (Minimal APIs with endpoint groups, or Controllers — pick one and stay consistent).
- **Database: MariaDB (decided).** Pick a current MariaDB **LTS** at project start and pin it in `docker-compose.yml`, CI and production.
- **EF Core** with migrations (code-first) through a MySQL-compatible provider configured with `MariaDbServerVersion`: **Pomelo.EntityFrameworkCore.MySql** (built on MySqlConnector; its README lists MariaDB LTS releases as tested). `[verify]` **before choosing versions:** at scan time Pomelo's latest published line targeted EF Core 9 (usable from a `net10.0` project), while a Microting fork advertises EF Core 10 builds — check NuGet for the current state, then pin one combination of .NET/EF Core/provider/MySqlConnector and record it in an ADR.
- **MariaDB specifics to design for:** `JSON` is an alias of `LONGTEXT` (store as text/owned types, add `JSON_VALID` checks if needed); choose `utf8mb4` + an explicit collation per column; use `UUID`/`INET6` types only if the pinned MariaDB version has them; index every filter column (BUG-41); run integration tests against a real MariaDB container (Testcontainers), never a SQLite/in-memory substitute.
- **Auth:** ASP.NET Core Identity (or a slim custom user store) + `JwtBearer`; short-lived access token + rotating refresh token (cookie); password hashing via Identity (PBKDF2) or Argon2id; lockout + rate limiting.
- **Mail:** MailKit behind an `IEmailSender` abstraction + templates (Razor/Scriban/Fluid); dev uses Mailpit.
- **Validation:** FluentValidation. **Mapping:** Mapperly/AutoMapper or manual. **Docs:** built-in OpenAPI + Scalar/Swagger UI. **Logging:** Serilog. **Jobs:** hosted services / Hangfire.
- **Files:** `IFileStorage` abstraction (local disk in dev, S3/Azure Blob in prod) for avatars/CVs/logos with content-type + size validation.
- **Packaging:** Dockerfile, `docker-compose.yml` (api + db + mailpit + web), health checks.

**Migration plan**
- [ ] 1. Freeze the PHP contract: write an OpenAPI spec (or Postman collection) of the 38 existing actions; capture sample responses as golden tests. (Do SEC-01/02/03 PHP hotfixes first if PHP stays live.)
- [ ] 2. Scaffold solution (`Api`, `Application`, `Domain`, `Infrastructure`, `Tests`), config via env/user-secrets, Serilog, ProblemDetails, CORS, rate limiting, health checks, OpenAPI.
- [ ] 3. Model the DB in EF Core; **fix the schema while migrating**: `Job.Status`/`Role`/`ApplicationStatus` as enums, structured salary, `company_id`/`employers` table separate from `users`, `cv_files`/`avatars` as file metadata (not base64 in rows), `refresh_tokens`, `email_verifications`, `password_reset_tokens` (hashed, single-use), `contact_messages`, `audit_logs`, indexes from BUG-41, UTC timestamps, soft-delete on users/jobs. Dedupe categories.
- [ ] 4. Write a **one-off data importer** from the existing MariaDB dump (`server/jobhot.sql`) (users/jobs/applications/saved_jobs/categories), re-using bcrypt hashes (Identity can verify `$2y$` via a custom `IPasswordHasher` that upgrades on next login) — or force password reset.
- [ ] 5. Implement endpoints in this order: **auth → public read (jobs, job, categories, stats) → seeker (profile, saved, applications, apply) → employer (company, jobs CRUD, applicants, status, CV download) → admin → contact/ratings.**
- [ ] 6. Integration tests per endpoint (auth required? right role? validation? happy path?) using `WebApplicationFactory` + Testcontainers.
- [ ] 7. Point the Vite dev proxy at the .NET API behind a feature flag (`VITE_API_URL`); run both back ends in parallel on staging, compare responses, then cut over.
- [ ] 8. Decommission `server/` (PHP, PHPMailer, `.htaccess`, SQL dump); remove the `?action=` style entirely.

**Endpoint mapping (PHP `?action=` → REST)**

| PHP action(s) | New route | Auth |
|---|---|---|
| `get-jobs` | `GET /api/v1/jobs?keyword&categoryId&workType&level&location&salaryMin&sort&page&pageSize` (only `active`) | public |
| `get-job` | `GET /api/v1/jobs/{id}` (+ related jobs) | public (active only; owner/admin can see others) |
| `get-categories` | `GET /api/v1/categories` · `GET /api/v1/lookups` (work types, levels, locations, experience) | public |
| `get-stats` | `GET /api/v1/stats` (cached) | public |
| `login` / `register` | `POST /api/v1/auth/login` · `POST /api/v1/auth/register` | public |
| *(new)* | `POST /auth/refresh` · `POST /auth/logout` · `POST /auth/verify-email` · `POST /auth/resend-verification` · `POST /auth/change-password` | mixed |
| `forgot-password` / `verify-otp` / `reset-password` | `POST /auth/forgot-password` · `POST /auth/verify-otp` · `POST /auth/reset-password` (single-use token) | public, rate-limited |
| `get-user-profile` / `update-profile` | `GET/PUT /api/v1/me/profile` · `PUT /me/avatar` · `PUT/GET /me/cv` (multipart) | seeker |
| `get-saved-jobs` / `save-job` / `unsave-job` | `GET /me/saved-jobs` · `PUT /me/saved-jobs/{jobId}` · `DELETE /me/saved-jobs/{jobId}` | seeker |
| `get-applied-jobs` / `apply-job` / `check-job-status` | `GET /me/applications` · `POST /jobs/{id}/applications` · `DELETE /me/applications/{id}` (withdraw) · job detail returns `viewerState {applied, saved}` when authenticated | seeker |
| `get-jobs-by-industry` | `GET /me/recommended-jobs` | seeker |
| `get-employer-profile` / `update-employer-profile` | `GET/PUT /api/v1/employer/company` · `PUT /employer/company/logo` | employer |
| *(missing today)* | `GET/POST /employer/jobs` · `GET/PUT/DELETE /employer/jobs/{id}` · `POST /employer/jobs/{id}/close` · `GET /employer/jobs/{id}/applications` · `PATCH /employer/applications/{id}` · `GET /employer/applications/{id}/cv` | employer (owner only) |
| `admin-get-stats` | `GET /admin/stats` | admin |
| `admin-get-users` / `admin-update-user` / `admin-delete-user` | `GET /admin/users?search&role&status&page` · `PATCH /admin/users/{id}` · `DELETE /admin/users/{id}` | admin |
| `admin-get-jobs` / `admin-update-job` / `admin-delete-job` / `approve-job` / `delete-job` | `GET /admin/jobs` · `PATCH /admin/jobs/{id}` (status + reason) · `DELETE /admin/jobs/{id}` | admin |
| `admin-get-categories` / `-add-` / `-update-` / `-delete-category` | `GET/POST /admin/categories` · `PUT/DELETE /admin/categories/{id}` | admin |
| `contact` | `POST /contact` (store + queue email, captcha/rate limit) | public |
| `submit-rating` | `POST /ratings` (one per user/IP/day) | public |
| `send-confirm-email`, `get-users`, `get-employers` | **drop** (unused / insecure) | — |

**Skill gates for this migration:** `dotnet-patterns`, `coding-standards`, `csharp-testing`, `mysql-patterns` (+ MariaDB rule in §A.3) apply to every step above.

**Cross-cutting requirements for the new API**
- [ ] Every list endpoint paginated; every write validated; every error a ProblemDetails with a stable `code` for i18n.
- [ ] Authorisation by policy (`SeekerOnly`, `EmployerOwnsJob`, `AdminOnly`) + resource-based checks (employer can only touch their own jobs/applicants).
- [ ] Time stored in UTC; deadlines treated as end-of-day `Asia/Ho_Chi_Minh`.
- [ ] Rate limits on auth, OTP, contact, ratings, search.
- [ ] Idempotent apply (unique index + handle race → 409, not 500).
- [ ] No base64 blobs in JSON; no `SELECT *`; projections only.

---

## 10. 🎨 Redesign the entire UI (Vite + Tailwind CSS v4)

**Skill gates:** `frontend-design-direction` (decide direction first) → `frontend-design` (implement) → `react-patterns`, `react-performance`, `react-testing` (§A).

**Step 0 — design direction brief (blocking).** Before any component is built, produce `docs/design/direction.md` using `frontend-design-direction`: audience (job seekers / employers / admins in Vietnam), brand personality, the visual direction chosen *and the alternatives rejected*, typography, colour, layout/density, motion principles, imagery/iconography approach, and 3–5 "this must not look like a generic job-board template" rules. `frontend-design` then implements that brief. No page redesign starts without an approved brief. `P1`

**Goals:** consistent design system, mobile-first, accessible (WCAG 2.2 AA), fast, one styling approach (Tailwind only — remove all inline `style={{…}}`), dark mode ready, no emoji-as-icons.

**Foundations**
- [ ] Research & wireframes (Figma/Penpot) for: Landing, Job search/results, Job detail, Auth (login/register/forgot), Seeker dashboard (profile, CV, saved, applications), Employer dashboard (jobs, applicants, company), Admin console. Review with real users/stakeholders before building.
- [ ] Brand + tokens in Tailwind v4 `@theme`: colour scale (**superseded by §10b — the Ember palette replaces the purple identity**; the contrast rules still apply: never white text on the orange fill, deep orange for orange text), semantic tokens (`--color-bg`, `--color-surface`, `--color-primary`, `--color-danger`, …), type scale, spacing, radii, shadows, motion durations. Provide light + dark values.
- [ ] Typography: one variable font (self-hosted, with Vietnamese subset), line-height/measure for long job descriptions.
- [ ] Iconography: replace emoji (`💻 📣 🎨 …`, ❤️/🤍) with one icon set (e.g. `lucide-react`) — category icons stored as **icon keys**, not emoji characters (DB column is `VARCHAR(10)` emoji today).
- [ ] Component library: build on an accessible headless base (Radix UI / React Aria / shadcn/ui-style copy-in components) styled with Tailwind — Button, Input, Select, Combobox, Checkbox/Radio, Switch, Tabs, Dialog/Drawer, Dropdown, Tooltip, Toast, Table, Pagination, Badge, Avatar, Card, Skeleton, Breadcrumb, EmptyState, FileDropzone, Stepper. Use `class-variance-authority` + `tailwind-merge` for variants. Document in Storybook (optional).
- [ ] Layout shells: public layout (header/footer), app layout with responsive sidebar/bottom-nav for dashboards, auth layout. Container widths, grid rules, sticky behaviours, safe-area insets.

**Pages**
- [ ] **Landing** — real stats (BUG-34), search-first hero, featured categories, featured employers, how-it-works, testimonials from real ratings, clear CTAs for seekers vs employers.
- [ ] **Job search** — two-pane list/detail on desktop, filter drawer on mobile, active-filter chips, sort, pagination/infinite scroll, URL-synced state, saved-search + alert CTA.
- [ ] **Job detail** — clear apply panel (sticky on mobile), salary/deadline/location facts, company card, related jobs, share/save, structured sections (responsibilities, requirements, benefits), JSON-LD.
- [ ] **Auth** — single clean split layout, social sign-in buttons, inline validation, password manager friendly, OTP component with paste + auto-advance, success/failure states.
- [ ] **Seeker dashboard** — profile completeness, CV manager, applications timeline with statuses, saved jobs, alerts.
- [ ] **Employer dashboard** — KPI overview, job table with status filters, job editor (rich text with sanitised output), applicant pipeline (kanban or table) with CV preview, company profile, plan/billing (if any).
- [ ] **Admin console** — data tables with server-side search/sort/pagination, moderation queue, category manager, audit log, analytics charts.
- [ ] **System pages** — 404, 403, 500, maintenance, cookie/consent banner, privacy & terms.

**Quality bars**
- [ ] Responsive at 360 / 768 / 1024 / 1440; no horizontal scroll; touch targets ≥ 44 px.
- [ ] Keyboard-complete, visible focus, screen-reader labels, reduced-motion, contrast ≥ 4.5:1 (axe + manual checks).
- [ ] Core Web Vitals targets (LCP < 2.5 s, CLS < 0.1, INP < 200 ms) on a mid-range phone; image/logo optimisation and lazy loading.
- [ ] Visual regression tests (Playwright screenshots or Chromatic) for the component library.
- [ ] Remove dead CSS/inline styles; Tailwind only; no `!important`; design tokens as the single source of truth.

---

## 10b. 🖼️ Redesign — "Ember" direction (delivered with this file)

**Status:** a draft brief, tokens and six reference frames exist in **`docs/design/`** (shipped as `jobhot-design-pack.zip`; copy to the repo root). Frames: desktop 1280 + mobile 390 for home, job search, job detail. They come from a design board; a native Figma file could **not** be produced from the tooling used, so none exists. To get one, import the `frames/*.html` with an HTML-to-Figma plugin (e.g. *html.to.design*; `[verify]` current features) or rebuild from the tokens. The first violet/amber board versions were an earlier proposal and are **superseded**.

**Direction:** cream ground · near-black ink · one hot orange; large serif headlines (Fraunces) + Be Vietnam Pro for UI; solid content surfaces; "liquid glass" only on floating chrome (header, mobile bottom nav, sticky apply/summary bar, filter sheet) with mandatory solid fallbacks. Material 3 is used for *structure* (tokens, state rules, 48 px targets, bottom sheets), not for its stock look or MUI. Full reasoning: `docs/design/direction.md`.

| Token | Value | Rule |
|---|---|---|
| `cream` / `surface` | `#FFF8F0` / `#FFFFFF` | page / cards, inputs |
| `ink` | `#1A1410` | text 17.3:1 on cream |
| `muted` | `#5F534A` | 7.1:1 on cream |
| `line` | `#EADFD3` | hairlines, card borders |
| `ember` | `#FF5A1F` | **button fill only, with `ink` text (5.9:1). White text on it fails.** |
| `ember-deep` | `#B83B08` | orange as text/links (5.4:1 on cream) |
| `ember-soft` | `#FFE6D6` | chips, selected states — **not** for static info tiles (NEW-71) |
| `sunken` | `#F6EEE4` | neutral tiles/wells (ink 15.9:1, muted 6.5:1) |
| `line-strong` | `#857668` | control boundaries: 4.4:1 on white (needs 3:1); `line` is decorative only (1.25:1) |
| `success` / `danger` / `info` | `#1C6B3A` / `#B3261E` / `#1F5A91` on `*-soft` | text 5.6–6.2:1 on their soft backgrounds; always with icon/text |
| `focus` | `#1A1410` | 2 px ring + 2 px offset via `focus-ring` |
| Radii | 14 px controls · 16 px cards · 999 px pills | |

**Adoption checklist** (each is its own PR; skills per §A.2: `frontend-design-direction` → `frontend-design` → `react-patterns` → `react-performance` → `react-testing`)
- [ ] **DES-01 · Approve the brief.** Owner signs off `docs/design/direction.md` (colour/brand check vs competitors, logo, headline font). Blocks everything below. `P1`
- [ ] **DES-02 · Fonts.** *Test done (7th pass):* the `@fontsource-variable/fraunces` and `@fontsource/be-vietnam-pro` packages (OFL-1.1) cover every Vietnamese letter tested **only when the `latin`, `latin-ext` and `vietnamese` subsets are all loaded** (the `vietnamese` file alone lacks plain letters such as `â á ô ú`); a 64 px render of `ẤẦẨẪẬ ỔỖỘ ỨỪỬỮỰ Đ ẾỀỂỄỆ` showed no collisions at `line-height: 1.15`. **Still to do:** self-host those files (no Google Fonts request in production — better for CSP, SEC-18, and privacy), set display `line-height` ≥ 1.15 (≥ 1.25 for all-caps), and subset/preload to keep the font payload small. `P1`
- [ ] **DES-03 · Import `docs/design/tokens.css` (revision 2) into `src/index.css`** (Tailwind v4 `@theme` + `glass` + `focus-ring` utilities; revision 1 failed to compile — NEW-67); delete the global `.animate-fadeIn` (NEW-65); add `prefers-reduced-motion`. `P1`
- [ ] **DES-04 · Shared primitives** typed in TS: `Button` (variants: primary=ember+ink, secondary=outline ink, ghost), `Field` (label/hint/error wiring, NEW-64), `Chip`, `JobCard`, `Modal/Sheet`, `Toast`, `Skeleton`, `EmptyState`, `ErrorState`. No emoji, no inline `style`. `P1`
- [ ] **DES-05 · App shell:** one `Header` (≤ 64 px, glass, real nav, mobile menu — NEW-58), one `Footer` with legal links (NEW-63), mobile bottom nav for seekers, route manifest (§3f-C). `P1`
- [ ] **DES-06 · Build the three public screens** from the frames: Home (search-first, real stats only — NEW-61/BUG-34), Job search (URL-synced filters, chips, filter sheet on mobile — BUG-10/NEW-35), Job detail (role-aware apply panel — NEW-60; sticky bar on mobile). Compare against `frames/` with Playwright screenshots at 360/768/1024/1440. `P1`
- [ ] **DES-07 · Design what is missing** (see `direction.md` §11): auth screens, seeker profile/applications, employer & admin dashboards (dense, no glass), all loading/empty/error states, system pages, dark mode (success/danger/info/focus colours now exist in `tokens.css` rev 2). `P2`
- [ ] **DES-08 · Glass safety checks:** solid fallback verified with `prefers-reduced-transparency` and with `backdrop-filter` disabled; text over glass ≥ 4.5:1 on the worst background; scroll performance tested on a mid-range Android. `P2`
- [ ] **DES-09 · Keep the board and the code in sync:** when a frame changes, update `docs/design/frames/` and note it in the PR. Frames are reference, not source of truth for behaviour. `P3`

**Not decided / not designed:** logo (the flame is a placeholder), photography, illustration style, dark mode, dashboard layouts.

---

## 11. 🗺️ Suggested order of work

| Phase | Goal | Contents |
|---|---|---|
| **0 — This week** | Stop the bleeding | Rotate Gmail app password + JWT secret (SEC-03); if PHP stays online at all: fix JWT/reset-token verification (SEC-01/02), add `status='active'` filters (SEC-05) and a hard `LIMIT` on `get-jobs` (NEW-108), delete `send-confirm-email` (SEC-07), move SQL out of web root (SEC-04), basic rate limits (SEC-06). Commit `vite.config`, fix `.gitignore` (BUG-01/02). **5th-pass additions (only if PHP stays online):** verify `exp` (NEW-42), harden `.htaccess` (NEW-47), set `jobs.status` default to `pending` (NEW-44). **10th-pass additions:** fix the `jobs` seed tuples and add `SET NAMES utf8mb4;` (NEW-97/98) so local testing is meaningful; add the missing quality gate (NEW-103/§A.5). |
| **1 — Foundations** | Make it buildable & testable | Repo layout, CI, lint/format, `.env` handling, Docker compose, README, OpenAPI contract of the current API, API client + TanStack Query skeleton, TS toolchain in `allowJs` mode (§8 setup). |
| **1b — Deployability** | One-command deploy | §12 DEP-01…DEP-09: Dockerfiles, compose, Caddy, `.env.example`, CI image build, staging, backups. Runs in parallel with phase 1; **nothing goes on the public internet before the Go-live gate (§12.5).** |
| **2 — .NET API** | Correct back end | §9 steps 2-8: schema redesign, auth, public read, seeker, **employer job & applicant management (the missing core)**, admin, files, email, background jobs, tests. |
| **3 — TypeScript** | Typed front end | §8 conversion order, generated API types, forms with zod, split `Employer`/`Dashboard`. Can overlap with phase 2 once the OpenAPI spec exists. |
| **4 — UI redesign** | New look & accessibility | §10: tokens → components → pages (public pages first, dashboards last) — build on the typed components from phase 3 so redesign and TS don't fight over the same files. |
| **5 — Features** | Growth | §5 growth items: alerts, notifications, company pages, SEO/prerender, i18n, 2FA, analytics. |

> **Tip:** do the TS conversion of a screen *immediately before* redesigning it, and redesign against the new API — touching each file once instead of three times.

> **Agent gates apply in every phase (§A).** Phase 0 hotfixes are the one exception to "TypeScript first" — they may be plain PHP/JS because the code is being retired — but they still need a regression test or a documented manual check.
>
> **Order of skills by phase:** Phase 0–1 `coding-standards` + `vite-patterns` · Phase 2 `dotnet-patterns` + `csharp-testing` + `mysql-patterns` · Phase 3 `react-patterns` + `frontend-patterns` + `react-testing` · Phase 4 `frontend-design-direction` → `frontend-design` + `react-performance` · Phase 5 all of the above.

---

## 12. 🚀 Make it easy to deploy online (front end + back end)

> **Hard rule:** do **not** put the current PHP build on the public internet. SEC-01/02/03 let anyone become admin, reset any password, and the SMTP password is in the source. For a demo before the .NET API exists, run it on `localhost` or a private network only, with throw-away secrets and no real mail account.

**Skill gates:** `security-review` (+ its `cloud-infrastructure-security.md`), `vite-patterns`, `dotnet-patterns`, `mysql-patterns` with the MariaDB rule (§A).

### 12.1 Target architecture — one domain, one command

```
Internet ──► Caddy (80/443, automatic HTTPS)
               ├── /api/*  ──► jobhot-api  (.NET, Kestrel, no public port)
               └── /*      ──► static Vite build (SPA fallback to index.html)
jobhot-api ──► MariaDB (private network only, named volume, nightly backups)
```

- **Same origin for UI and API** (`/api/v1/...`): no CORS in production (SEC-27), simple SameSite cookies, and the front end needs **no** build-time API URL — just a relative `/api` (replaces the 13 hard-coded `'/server/index.php'` constants, BUG-05).
- Everything is containers + one `docker-compose.yml`, so *the same stack runs on a laptop, a staging box and production.*
- Dev adds **Mailpit** (fake SMTP inbox) so OTP/welcome mails work without a real mailbox.

### 12.2 Hosting options (pick one; default = A)

| Option | Shape | Good for | Watch out |
|---|---|---|---|
| **A. Single VPS + Docker Compose + Caddy** *(recommended default)* | Everything on one Linux server | Cheapest, simplest, MariaDB is just a container, full control, fits one-command deploy | You own OS patching, backups and monitoring (DEP-07/10/13). Choose a region near your users (e.g. Singapore for Vietnam). |
| **B. Split hosting** | Static front end on a static/CDN host; API as a container on a PaaS; managed DB | Less server admin, free/cheap static hosting, preview deploys | Needs CORS + cookie-domain config (SEC-27). **Managed MariaDB is scarcer than MySQL/Postgres:** Azure Database for MariaDB was scheduled for retirement on 19 Sep 2025 (Microsoft points to MySQL Flexible Server); AWS RDS still offers MariaDB. Otherwise run MariaDB yourself with backups. |
| **C. Hybrid** | Front end on CDN, API + MariaDB containers on a VPS | Fast global static delivery, simple back end | Two deploy targets, CORS needed |

`[verify]` current prices, free tiers, regions and supported MariaDB versions at decision time — they change often and were not checked here. Record the decision in `docs/decisions/ADR-deploy.md`.

### 12.3 Deliverables (each is a checkbox; `P1` unless noted)

- [ ] **DEP-01 · API image.** Multi-stage `Dockerfile` (SDK build → `aspnet` runtime), **non-root user**, `HEALTHCHECK` on `/health/ready`, `ASPNETCORE_URLS=http://+:8080`, no secrets baked in, small image, pinned base-image tags. (`dotnet-patterns`)
- [ ] **DEP-02 · Web image.** Multi-stage `Dockerfile` (Node build with `npm ci` → copy `dist/` into Caddy or nginx), SPA fallback, long-lived `immutable` cache headers for hashed assets, `no-cache` for `index.html`. Strip `console` in production (SEC-25).
- [ ] **DEP-03 · Compose files.** `docker-compose.yml` (prod: proxy, api, db, one-shot `migrate`) + `docker-compose.dev.yml` (adds Mailpit, exposed DB port, hot reload). `restart: unless-stopped`, healthchecks with `depends_on: condition: service_healthy`, named volumes, **DB and API not published to the host**, resource limits.
- [ ] **DEP-04 · Reverse proxy.** `Caddyfile`: automatic HTTPS, `encode zstd gzip`, `/api/*` → API, SPA fallback, security headers (HSTS, `X-Content-Type-Options`, `Referrer-Policy`, `Permissions-Policy`, a real CSP — SEC-18), request-size limit matching the API's upload limit (NEW-15), basic rate limits for `/api/v1/auth/*`.
- [ ] **DEP-05 · Configuration & secrets.** Committed `.env.example` listing *every* variable (DB, JWT signing key, SMTP, `AppBaseUrl`, allowed origins); real values only on the server/platform (env file with `chmod 600`, Docker/Compose secrets, or the platform's secret store). The API **fails fast at startup** if a required value is missing or still a placeholder. Separate values per environment; rotate after SEC-03.
- [ ] **DEP-06 · Database lifecycle.** EF Core **migrations bundle** run by a one-shot `migrate` service/step *before* the API starts (not ad-hoc on boot in production). A `seed-admin` CLI command that creates the first admin with a **generated password printed once** (replaces seeded users — SEC-21/23). Application DB user has only needed privileges (never `root`); MariaDB not reachable from outside the compose network. (`mysql-patterns` + MariaDB rule)
- [ ] **DEP-07 · Backups & restore drill.** Nightly `mariadb-dump` (or `mariabackup`) to **off-server** storage, encrypted, with retention; stored CV/avatar files included once they leave the DB. A documented, *tested* restore procedure (`make restore`) — an untested backup isn't one. `P0` before go-live.
- [ ] **DEP-08 · CI/CD (GitHub Actions).** On PR: typecheck, lint, tests, `dotnet test`, `npm audit` + `dotnet list package --vulnerable`, secret scan, image build. On merge to `main`: build and push images to a registry tagged with the commit SHA → deploy to **staging** automatically → **production** after manual approval (SSH `docker compose pull && docker compose up -d`, or the PaaS deploy action). One-command **rollback** to the previous tag. Deploy credentials only in GitHub Environments secrets.
- [ ] **DEP-09 · One-command scripts.** `make dev` · `make test` · `make build` · `make deploy ENV=staging|prod` · `make logs` · `make backup` · `make restore` · `make rollback` (or `just`). New contributors/agents shouldn't need tribal knowledge.
- [ ] **DEP-10 · Health & monitoring.** `/health/live` + `/health/ready` (DB reachable), an external uptime check, structured logs (Serilog → files/stdout with rotation), error tracking, disk/CPU/DB alerts, a status note for maintenance (§10 system pages).
- [ ] **DEP-11 · Domain, DNS, TLS, mail.** Register/point the domain, DNS A/AAAA records, automatic certificate renewal (Caddy), **dedicated sender** with SPF + DKIM + DMARC (NEW-07/24), HSTS only once HTTPS is verified.
- [ ] **DEP-12 · Server hardening** (from `cloud-infrastructure-security.md` principles): SSH keys only, no root login, firewall allowing only 80/443 + SSH, unattended security updates, fail2ban or equivalent, non-root containers, read-only filesystems where possible, least-privilege tokens, image vulnerability scan in CI.
- [ ] **DEP-13 · `docs/deploy.md`.** First-time server setup, required DNS records, how to deploy, roll back, rotate a secret, restore a backup, and what to check after a release. Written so a stranger can follow it end to end.
- [ ] **DEP-14 · Smoke test after every deploy.** Scripted: `GET /health/ready`, load `/`, `GET /api/v1/jobs`, log in with a seeded *staging-only* user (Playwright or curl). Failing smoke test → automatic rollback.
- [ ] **DEP-15 · Staging + previews.** Staging identical to production (own DB, own secrets, fake mail); optional per-PR front-end preview deploys. `P2`
- [ ] **DEP-17 · Front-end host config as code.** Whatever host is chosen (§12.6): commit its SPA-fallback rule (`vercel.json` rewrite / Netlify or Cloudflare `_redirects` / Caddy `try_files`), the `/api` routing, and cache headers, so deep links like `/jobs/12` survive a refresh and a new environment is reproducible. `P1`
- [ ] **DEP-16 · Cost & capacity notes.** Document expected resource needs, how to scale (bigger VPS first; then split DB/API), and where the first bottleneck will be (DB indexes — BUG-41; file storage — SEC-12). `P3`

### 12.4 Reference skeleton (illustrative — pin real versions and verify before use)

```yaml
# docker-compose.yml (production, abbreviated)
services:
  proxy:
    image: caddy:<pinned>
    ports: ["80:80", "443:443"]
    environment: [DOMAIN]
    volumes: ["./Caddyfile:/etc/caddy/Caddyfile:ro", "web_dist:/srv:ro", "caddy_data:/data"]
    depends_on: { api: { condition: service_healthy } }
    restart: unless-stopped
  api:
    image: ghcr.io/<owner>/jobhot-api:${TAG}
    env_file: .env                      # never committed
    depends_on: { db: { condition: service_healthy }, migrate: { condition: service_completed_successfully } }
    healthcheck: { test: ["CMD", "curl", "-f", "http://localhost:8080/health/ready"] }
    restart: unless-stopped             # no "ports:" — only the proxy can reach it
  migrate:
    image: ghcr.io/<owner>/jobhot-api:${TAG}
    command: ["./efbundle"]             # EF Core migrations bundle
    env_file: .env
    depends_on: { db: { condition: service_healthy } }
  db:
    image: mariadb:<pinned-LTS>
    environment:
      MARIADB_DATABASE: jobhot
      MARIADB_USER: jobhot_app          # not root
      MARIADB_PASSWORD_FILE: /run/secrets/db_password
      MARIADB_ROOT_PASSWORD_FILE: /run/secrets/db_root_password
    volumes: ["db_data:/var/lib/mysql"]
    healthcheck: { test: ["CMD", "healthcheck.sh", "--connect", "--innodb_initialized"] }
    restart: unless-stopped             # no "ports:"
volumes: { db_data: {}, caddy_data: {}, web_dist: {} }
```

```caddyfile
{$DOMAIN} {
    encode zstd gzip
    header {
        Strict-Transport-Security "max-age=31536000"
        X-Content-Type-Options "nosniff"
        Referrer-Policy "strict-origin-when-cross-origin"
        -Server
    }
    handle /api/* { reverse_proxy api:8080 }
    handle { root * /srv
             try_files {path} /index.html
             file_server }
}
```

### 12.5 Go-live gate (all must be true before the first public deploy)

- [ ] Every `P0` item in §1 and §2b is done and verified: SEC-01, 02, 03, 04, 05, 06, 07, 08, 23, 26 (and NEW-07).
- [ ] The `security-review` checklist (§2b) shows **no FAIL** rows; `npm audit` and `dotnet list package --vulnerable` are clean or have a written exception.
- [ ] Employer job management and applicant management are real, not local state (BUG-25/27) — otherwise the main product flow is fake.
- [ ] Backups run **and a restore has been tested** (DEP-07).
- [ ] HTTPS works, security headers pass an external scan, mail passes SPF/DKIM/DMARC, rate limits are on (SEC-06).
- [ ] First admin created via the CLI with a generated password; no seeded/test users exist in production.
- [ ] Privacy policy, terms and consent text are live (SEC-20); a smoke test and rollback have been rehearsed on staging (DEP-14).
- [ ] No demo/placeholder text or fake data paths are reachable by users (NEW-51, BUG-25, BUG-28); `jobs.status` defaults to `pending` (NEW-44); dashboards show errors instead of spinning forever (NEW-48).
- [ ] A clean-clone seed import yields the expected row counts and correct Vietnamese text (NEW-97, NEW-98), and the quality gate from §A.5 exists and is green on `main` (NEW-103).

### 12.6 Front-end hosting: Vercel vs the alternatives (answer to "is Vercel the best choice?")

**Short answer:** Vercel is a good host for a Vite SPA, but it is **not automatically the best choice for JobHot**, mainly because of its free-plan terms and because your back end lives elsewhere.

| Host | What it is good at | Catch (as of this scan — `[verify]` before deciding) |
|---|---|---|
| **Vercel** | Excellent DX, instant preview deployments per PR, global CDN. Strongest for Next.js; for a plain Vite SPA you only use its static hosting + rewrites. | Vercel's own docs say the **Hobby (free) plan is restricted to non-commercial, personal use**; any commercial use needs **Pro** (listed at $20 per user/month with $20 of included usage). Hobby usage limits are hard (e.g. ~100 GB transfer/month per third-party summaries). Front-end only — no Docker, no database. |
| **Cloudflare Pages / Workers static assets** | Cloudflare's docs state requests to static assets are **free and unlimited** on free and paid plans; no bandwidth/egress charges on the paid plan either. Fast global CDN, free preview deployments. | Limits: 20,000 files per version and 25 MiB per file; Pages Functions on the free plan are capped (100,000 requests/day). Their commercial-use terms for the free plan were **not checked** here — read them. Config style differs (`_redirects`, `wrangler`). |
| **Netlify** | Similar DX to Vercel; a third-party 2026 comparison reports that its free tier **allows commercial use** within limits (credit-based, hard limit, no overage). | Pricing model has changed more than once recently — confirm the current free-tier terms and limits. |
| **Your own server (Option A, §12.2)** | Fewest moving parts: Caddy serves the build and proxies `/api` on one domain; no third-party limits, no CORS. | No preview deployments out of the box; you operate the server and the CDN story (can put Cloudflare's free CDN in front). |

**Recommendation for JobHot**
1. **Student/portfolio/demo, no money involved:** Vercel Hobby is acceptable and the easiest start.
2. **Anything commercial** (real employers, ads, paid listings, a company behind it): don't rely on Hobby. Either pay for **Vercel Pro**, or pick **Cloudflare Pages** (best free static value) or **Netlify** (after confirming terms), or serve the build from the **same VPS** as the API.
3. **If you want the fewest things to manage → Option A** (one VPS: Caddy + .NET API + MariaDB). If you want a separate static host → **Cloudflare Pages** is the strongest default on cost; Vercel remains fine if you accept its plan terms.

**If you stay on Vercel — do these things**
- [ ] **SPA fallback.** Add `vercel.json` with a catch-all rewrite to `/index.html` (without it, refreshing `/jobs/12` or `/employer` returns 404). Keep static assets cached with long `immutable` headers.
- [ ] **Use a custom domain and keep UI + API on one site.** Put the front end on `example.com` and the API on `api.example.com`: different *origins* (CORS needed, SEC-27) but the *same site*, so `SameSite` cookies work. With the default `*.vercel.app` URL plus an API on an unrelated domain, cookies become third-party/cross-site and browsers may block them — one more reason to prefer a custom domain.
- [ ] **Or proxy `/api` through Vercel rewrites** (`/api/(.*)` → your API origin) to get same-origin and drop CORS. Trade-offs to check: an extra network hop, API traffic counts toward Vercel bandwidth, proxy timeouts and body-size limits may affect CV uploads, and the API will see Vercel's addresses — configure trusted forwarded headers (`X-Forwarded-For`) before relying on IP rate limits (SEC-06, NEW-23).
- [ ] **Env vars:** only `VITE_*` public values in Vercel; never secrets (the browser bundle is public). Remove hard-coded `/server/index.php` (BUG-05) in favour of `VITE_API_URL` or a relative `/api`.
- [ ] **Previews are public by default** unless protected (feature/plan dependent): point previews at the **staging** API, never at production data (DEP-15).
- [ ] **SEO:** a static SPA shell has no per-job HTML for crawlers on *any* of these hosts; plan the prerender/SSR work in §5 regardless of host.
- [ ] Record the decision (host, plan, domain layout, API routing) in `docs/decisions/ADR-frontend-host.md`; implements DEP-17.
