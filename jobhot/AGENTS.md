# AGENTS.md — rules for every agent working on JobHot

Read this file first. It is short on purpose; the detail lives in `TODO.md` (§A is binding).

## Locked decisions
- Back end: **PHP → ASP.NET Core (.NET)**. Front end: **JavaScript → TypeScript**, keeping **React + Vite + Tailwind CSS v4**. Database: **MariaDB** (not MySQL — test migrations on a real MariaDB container).
- Design: **"Ember"** direction in `docs/design/` (brief → `direction.md`, tokens → `tokens.css`, reference frames → `frames/`) — **proposed, not yet approved** (DES-01 and the open owner questions in `direction.md` §12 are unticked). Read the brief before starting pixels, but don't treat colours/type/logo as final until DES-01 is done; ask if a task depends on them.
- Work is tracked by item ID in `TODO.md` (`SEC-xx`, `BUG-xx`, `NEW-xx`, `DES-xx`). One item (or one tight group) per branch/PR. Tick the box and add a one-line note when done.

## Skills are mandatory
Before writing code, load and follow the skills for the task (full table: `TODO.md` §A.1/§A.2). If a skill cannot be loaded, **stop and report it**; do not guess.

Install (project-local; installs to `.agents/skills`, and `.claude/skills` for Claude Code):
```bash
npx -y skills add affaan-m/ecc --skill <name> -y
```
Names: `coding-standards`, `frontend-patterns`, `react-patterns`, `react-performance`, `react-testing`, `vite-patterns`, `frontend-design-direction`, `dotnet-patterns`, `csharp-testing`, `mysql-patterns`, `agent-architecture-audit`, `security-review`.
Plus `frontend-design` from the `affaan-m/everything-claude-code` repo (verified install command): `npx -y skills add affaan-m/everything-claude-code --skill frontend-design -y`.
Verify what is installed: `bash scripts/check-agent-skills.sh` (exits non-zero if any are missing).

| Task | Load (in order) |
|---|---|
| Any task | `coding-standards` |
| React component / hook / page | `react-patterns` → `frontend-patterns` → `react-performance` → `react-testing` |
| Vite / Tailwind / tooling / env | `vite-patterns` → `coding-standards` |
| UI redesign (plan, then build) | `frontend-design-direction` → `frontend-design` → `react-patterns` → `react-testing` |
| .NET endpoint / service | `dotnet-patterns` → `coding-standards` → `csharp-testing` |
| DB schema / migration / query | `mysql-patterns` (MariaDB docs win on any difference) → `dotnet-patterns` |
| Auth, input, uploads, endpoints, secrets, email, infra | `security-review` **in addition to** the above |
| Changing these rules, CI or hooks | `agent-architecture-audit` |

Precedence when sources conflict: security items in `TODO.md` §1–§2 → decisions above → `coding-standards` → stack skills. Record non-trivial conflicts as an ADR in `docs/decisions/`.

## State of the repo (verified; read before assuming anything is wired up)
- **No quality gate exists yet.** There is no ESLint/Prettier config, no test runner, no CI workflow, no pre-commit hook, no `.env.example` and no `vite.config.js`. The gates under *Non-negotiables* are the **target**: the first PR is "add the gate" (`TODO.md` NEW-103, §A.5). Until it exists, run the checks by hand and paste the output in the PR. Never write "CI passed" or "tests pass" unless you ran them.
- **`server/jobhot.sql` is currently broken** (NEW-97: 7 `jobs` rows have 24 values for 25 columns, so the import aborts and leaves 0 jobs/applications) and charset-unsafe (NEW-98: no `SET NAMES utf8mb4`, so a `latin1` client double-encodes Vietnamese text on disk). Don't trust data from an unfixed import.
- **The PHP build is not safe to expose** (SEC-01: a forged, unsigned admin token is accepted — reproduced live). Run it on `localhost` only; do not deploy it, and do not add features to it beyond Phase 0 fixes.

## Run it before you edit (first session on this repo)
One command (localhost only; needs a running MariaDB, `php` 8.x, node, python3). **In a bare Debian/Ubuntu container with none of that installed** (no systemd — typical for sandboxes/CI), run `bash scripts/bootstrap-container.sh` first: it installs php-cli + MariaDB and starts MariaDB with `mysqld_safe`; it is idempotent.
```bash
bash scripts/dev-up.sh            # add --reset to drop and re-import the local `jobhot` DB
```
It imports the seed **through `scripts/fix-seed.py`** (the committed `server/jobhot.sql` still has the NEW-97/NEW-110 defect), forces utf8mb4, asserts `jobs` = 10, `applications` = 6 and a Vietnamese round-trip, starts the API on `:8081`, then Vite on `:5173` with a proxy (`scripts/vite.dev.config.js`). Manual equivalent:
```bash
(echo "SET NAMES utf8mb4;"; python3 scripts/fix-seed.py server/jobhot.sql) | mariadb -uroot --default-character-set=utf8mb4
php -S 127.0.0.1:8081 -t server
npm ci && npx vite --config scripts/vite.dev.config.js     # NOT `npm run dev`: there is no vite.config and it is git-ignored (BUG-01/NEW-109)
```
Baseline production build: `npx vite build --config scripts/vite.dev.config.js` → JS 395.70 kB (115.46 kB gzip). Record measurements (build size, lint counts, `npm audit`) with the command that produced them; tag anything unmeasured `[estimate]`.

## Commands that exist today
| Purpose | Command | Note |
|---|---|---|
| Dev stack | `bash scripts/dev-up.sh` | verified; Ctrl-C stops API + Vite |
| Build | `npx vite build --config scripts/vite.dev.config.js` | `npm run build` has no Vite config to use |
| Bare container → php + MariaDB | `bash scripts/bootstrap-container.sh` | root + apt; idempotent; local scratch use only |
| Reset scratch DB | `bash scripts/reset-db.sh` | drop + re-import via `fix-seed.py`, asserts users 14 / jobs 10 / applications 6 + a Vietnamese round-trip; run before **and after** destructive probes |
| Probe the API | `python3 scripts/probe_api.py <action> [--json '{…}'] [--as admin\|user\|employer] [--qs '&id=1']` | UTF-8-safe output; forged-token mode (SEC-01) refuses any non-localhost URL; import `call`/`forge` in your own scripts |
| Skills present | `bash scripts/check-agent-skills.sh` | proves installs only, not a gate |
| Dependency audit | `npm audit` | 12 findings today (1 low / 1 moderate / 10 high) |
| Lint / test / typecheck / CI | *do not exist yet* | NEW-103 is the first PR; never claim they passed |

## Known traps (each verified by running the project)
- **Seeded deadlines are all in the past** (NEW-107): "no open jobs / 0 days left" is a data issue, not a UI bug. Use relative dates in any new seed.
- **The public API leaks `closed`/`pending` jobs** (SEC-05) and **returns the whole table unpaginated** (NEW-108: 219 MB at 200 k rows). Don't build features on `get-jobs` as is.
- **Search misses `đ`** typed as `d` (NEW-106): test search changes with `dao tao`, `duong`, `ĐÀO`, not only accented text.
- **A forged unsigned JWT is accepted** (SEC-01): never test auth "successes" against the PHP build as if they proved anything; write the test against the .NET policy.
- **`vite.config.js` is git-ignored** (BUG-01): a file you create with that name will silently not be committed. Un-ignore it in the PR that adds it.
- **Source files are mostly CRLF** (BUG-04): preserve line endings; don't reformat. Use Python (not `cut -c`/`head -c`) to truncate Vietnamese text — byte slicing corrupts UTF-8.
- **Admin write endpoints say "success" when nothing changed** (NEW-117/118): deleting/updating a non-existent id returns 200, and admin accounts cannot be edited, suspended or deleted through the API at all (`WHERE role != 'admin'`). Verify a mutation by re-reading the row, never by the response message; don't "fix" a test by editing admin rows.
- **Vietnamese text exists in two Unicode forms** (NEW-124): the same phrase typed as NFD finds 0 jobs where NFC finds 1, and NFD names are stored as typed. Put NFC *and* NFD fixtures next to the `dao tao` / `ĐÀO` ones, and normalise to NFC in new code.
- **Invalid or oversized input often returns HTTP 500 with an empty body** (NEW-111/121): `rating.comment`, `dob`, `phone`, category `icon`. Not a network error — don't copy the SPA's "cannot reach server" handling for it.
- **A tool error can hide side effects**: "output was not valid UTF-8" (or a timeout) means the command may already have run. Run `bash scripts/reset-db.sh`, then repeat with Python-side printing.
- **Tailwind v4 scans every file under the root**, including Markdown and `docs/` (NEW-116): keep planning/design files out of the CSS with `@source not`.

## Using `TODO.md` (191 KB — do not load it whole)
Find work by ID: `grep -n "NEW-106" TODO.md`; read only the sections you need (§A rules, §1–2 security, §3* findings by pass, §10b design, §12 deploy). Findings are tagged `[verify]` (reproduce first), `P0–P3`, and `[x] ✅` when done. When you finish an item: tick it, add one line saying what you ran, and put new findings in a new dated section instead of editing history.

## Non-negotiables
- **No secrets in the repo** (keys, passwords, SMTP credentials, connection strings, JWT secrets). Use env vars / user-secrets and a committed `.env.example`.
- **TypeScript:** `strict`; no `any` without a justified comment; no `@ts-ignore` (use `@ts-expect-error` + reason). **C#:** nullable on, warnings as errors, `CancellationToken` through async chains, no `.Result` / `.Wait()`.
- Every behaviour change ships with a test; every bug fix ships with a regression test that failed before the fix.
- Every endpoint: authorised by policy, input validated, lists paginated, errors as ProblemDetails, integration-tested.
- Every UI change: keyboard-operable, labelled, visible focus (`focus-ring`), contrast ≥ 4.5:1 text / 3:1 control boundaries, usable at 360/768/1024/1440, Tailwind tokens only (no inline `style`, no emoji icons). Orange (`ember`) is a fill with `ink` text — never white text on it.
- DB changes only through migrations; review the generated SQL; index new filters/joins.
- A red gate blocks merge (typecheck, ESLint incl. `jsx-a11y`, Prettier, Vitest, `dotnet build -warnaserror`, `dotnet test`, secret scan, dependency audit). **Never weaken or bypass a gate to get green.**
- PRs touching auth/input/uploads/endpoints/secrets/email/infra include a completed `security-review` checklist (each item ticked or N/A with reason). Failures become `SEC-xx` items.
- **Reproduce first:** a `[verify]` item gets a failing test or a written repro before it is fixed; keep the repro in the PR. Don't report a finding or a fix as verified unless you ran it.
- **Seed and migration files are code:** import them into a throwaway MariaDB and assert row counts and a Vietnamese round-trip before committing.
- Don't touch unrelated files; line-ending normalisation is its own PR (BUG-04). If the code and `TODO.md` disagree, or an item is ambiguous, **stop and ask**.
- In the PR description state which skills were applied.

- **State-changing endpoints (new .NET code) return non-2xx when nothing changed**: unknown id → 404, forbidden/protected target → 403/409 with a reason; assert the affected-row count in the integration test (NEW-117, NEW-131). Never answer "success" for a no-op.
- **Normalise incoming text to NFC** (client and server) before validating, storing or searching it (NEW-124).

## Enforce in code, not only in prose
Anything above that a script can check should be a CI step or hook (see `TODO.md` §7, §A.3 rule 3). If you find a rule that exists only here, add the check.
