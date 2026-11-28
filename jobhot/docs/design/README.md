# docs/design

- `direction.md` — the design brief (TODO §10 Step 0). Read first.
- `tokens.css` — Tailwind v4 `@theme` tokens + `glass` utility. **Revision 2** (compiles on Tailwind 4.3.5; adds neutral, status and focus tokens). Not imported yet; adopt in a dedicated PR.
- `frames/*.html` — static reference exports of the six approved-for-discussion screens (desktop 1280 / mobile 390). Open in a browser; compare your build against them (e.g. Playwright screenshots).

Copy this folder to the repo root as `docs/design/`.
- `screenshots/*.png` — the six frames rendered with the real fonts (revision 2), for before/after comparison.
- Revision log: `direction.md` §13; findings with IDs: `TODO.md` §3g.
