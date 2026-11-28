# JobHot design direction — "Ember" (DRAFT for approval)

Status: **draft, produced from the design board** — satisfies TODO §10 *Step 0* once a human approves it. Board (live, private to its owner): https://claude.ai/artifact/GL9tp5ooP3GVYk5mTLq3pd
Frames here are static HTML exports of that board (`frames/`), for reference and screenshot comparison. They are **not production code**: inline styles, placeholder data, no behaviour.

## 1. Audience
Job seekers in Vietnam (mostly on mid-range phones), employers posting and reviewing, and admins moderating. Reading-heavy pages (job descriptions, salaries, deadlines) and form-heavy flows (register, profile, apply).

## 2. Personality
Warm, energetic, human, trustworthy. "JobHot" = heat and momentum, without looking like a template SaaS or a Google/Apple clone.

## 3. Direction chosen
**Cream ground · near-black ink · one hot orange.** Type-led layout (big serif headlines, few boxes), solid content surfaces, glass only on floating chrome.

Rejected, and why:
- *Original violet + amber* — generic SaaS look; kept only as a fallback.
- *Material 3 stock* — good structure (tokens, states, 48 px targets: **kept**), but the stock look reads as a Google product and MUI conflicts with Tailwind.
- *Full Liquid Glass* — hurts readability and performance on mid-range Android; glass is limited to floating chrome.
- *"Fresh" (teal + lime)* and *"Ink" (monochrome + electric)* — safe/cold respectively; not chosen.

## 4. Colour (contrast measured, WCAG 2.x ratios)
| Role | Hex | Check |
|---|---|---|
| Page / surface | `#FFF8F0` / `#FFFFFF` | — |
| Ink (text) | `#1A1410` | 17.3:1 on cream |
| Muted text | `#5F534A` | 7.1:1 on cream |
| Ember (button bg) | `#FF5A1F` | **ink text on it 5.9:1; white text fails — never use** |
| Ember-deep (orange text/links) | `#B83B08` | 5.4:1 on cream, 5.7:1 on white |
| Ember-soft (chips) | `#FFE6D6` | ember-deep on it 4.8:1 |
| Warn chip | `#FFF1C2` / `#6B4A00` | see tokens.css; recheck in the build |
Rule: orange is a *fill* (with dark text) or, as text, only the deep variant. Colour never carries meaning alone (add icon/text).

## 5. Typography
Display: **Fraunces** (headings only). UI/body: **Be Vietnam Pro**. Both via self-hosted variable files with the Vietnamese subset. **Verified (rev 2):** both packages are OFL-1.1; with the `latin` + `latin-ext` + `vietnamese` subsets loaded every tested Vietnamese letter exists (the `vietnamese` file alone lacks plain letters like `â á ô ú`), and a 64 px stacked-diacritic render was clean at `line-height: 1.15` (use ≥ 1.25 for all-caps). Still to do: self-host, subset, preload. Scale used on the board: 14/16/18 body, 24/26/36/40/44/64 display.

## 6. Layout, density, shape
8-pt grid; content max-width ≈ 1200 px; cards 16 px radius, controls 14 px, panels up to 32 px; hairline borders (`line`) instead of heavy shadows; generous whitespace on public pages, **denser, flat, glass-free surfaces for employer/admin tables** (not yet designed).

## 7. Glass rules (floating chrome only)
Allowed: header, mobile bottom nav, sticky summary/apply bar, filter bottom sheet. Forbidden: cards, forms, tables, reading text. Required: solid fallback for `prefers-reduced-transparency` and no `backdrop-filter` support; test blur on a mid-range Android before shipping; keep text ≥ 4.5:1 over the worst-case background.

## 8. Motion, imagery, icons
Short (150–200 ms) ease-out transitions; honour `prefers-reduced-motion`. No decorative circles/gradients. Replace emoji with one line-icon set (e.g. lucide); category icons stored as keys. Company logos with initials fallback.

## 9. "Must not look generic" rules
1. Headlines are serif and large; no gradient hero.
2. Exactly one saturated colour; orange only for the primary action and "new/urgent" signals.
3. No emoji as icons; no stock illustrations of people at laptops.
4. Cards are white with hairline borders — no coloured left borders, no heavy drop shadows.
5. Glass is the exception, not the surface.

## 10. Frame → route → TODO map
| File | Width | Route | Screen | Fixes / relates to |
|---|---|---|---|---|
| `frames/ember-desktop-home.html` | 1280 px | `/` | Landing / home | BUG-34, NEW-58, NEW-61, NEW-62 |
| `frames/ember-desktop-jobs.html` | 1280 px | `/jobs` | Job search + filters | BUG-10, BUG-15, NEW-34, NEW-35 |
| `frames/ember-desktop-detail.html` | 1280 px | `/jobs/:id` | Job detail + apply panel | BUG-17, NEW-37, NEW-60 |
| `frames/ember-mobile-home.html` | 390 px | `/` | Landing / home (mobile) | NEW-58, NEW-62 |
| `frames/ember-mobile-jobs.html` | 390 px | `/jobs` | Job search (mobile) | NEW-38 |
| `frames/ember-mobile-detail.html` | 390 px | `/jobs/:id` | Job detail (mobile) | NEW-60 |

## 11. Not designed yet (do before/with the build)
- Login, register (stepper), forgot-password (OTP), seeker profile/CV/applications.
- Employer dashboard (job editor, applicant pipeline, company) and admin console — dense tables, solid surfaces only.
- States: loading skeletons, empty, error + retry, disabled, focus rings, toasts, confirm dialogs.
- 404/403/500, cookie/consent, privacy/terms.
- Dark mode, real logo/favicon (the flame mark on the board is a placeholder).
- Real copy and real numbers: every `[placeholder]` must come from data; remove any claim you can't back up (NEW-61).

## 12. Open decisions for the owner
- Brand check: is orange too close to competitors in the Vietnamese market?
- Keep the "JobHot" flame mark, or commission a logo?
- Approve Fraunces after the Vietnamese rendering test, or pick a fallback (e.g. a Vietnamese-ready sans for headings).

## 13. Review log — revision 2 (2026-11-28)
Reviewed by rendering the six frames (with the real fonts), recomputing contrast, compiling `tokens.css` and checking font glyph coverage. Full list with IDs: `TODO.md` §3g.

**Fixed in this revision:** `tokens.css` compile error (nested `@utility`); added `sunken`, `line-strong`, status colours, `focus` token + `focus-ring` utility and a reduced-motion rule; outlined buttons that lost their border; wrapping "Tìm việc"; misaligned/overflowing search rows; duplicate apply CTAs on desktop detail (side panel now sticky, back link added); static fact tiles recoloured from `ember-soft` to neutral (rule 2 of §9) with the deadline tile as the single warm tile; real icons + `aria-current` on the mobile bottom nav; location field on mobile home; salary promoted to its own 16 px line on every card.

**Confirmed correct:** every contrast ratio in §4 (white on `ember` is 3.1:1 and must stay forbidden).

**Open (design work still to do):** job-search sort/pagination/extra filters and states (NEW-75), link semantics of the card (NEW-76), "Mới"/deadline rules (NEW-77), hero balance (NEW-79), plus everything in §11.
