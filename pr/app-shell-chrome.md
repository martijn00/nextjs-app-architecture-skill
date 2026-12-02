# Add an app shell reference for persistent chrome

The skill covers pages and their boundaries, but not the layout that wraps them on every route. In a large app, the shell (header, sidebar, breadcrumbs, badges, theme, persisted preferences) is paid on every navigation and in every prefetched App Shell, so its mistakes cost the most. This PR adds `references/app-shell.md` with those decisions, and a section on URL state under prerendering and hidden routes in `references/ux-patterns.md`.

The text targets Next.js 16.5.0 and was checked against its bundled docs (streaming, preventing flash before hydration, preserving UI state, single-page applications).

## Changes

- `references/app-shell.md` (new):
  - Chrome as `<Suspense>` slots beside `children`. `fallback={null}` only for usually-empty slots, and shared reads start once.
  - A sidebar fallback that is real navigation, built from the static config, with no `usePathname()`.
  - One typed navigation config for the sidebar, the command palette and the breadcrumbs.
  - Pathname-dependent chrome in small `NavLink` and breadcrumb leaves.
  - Badge counts in their own short-lived private entry, separate from the session and access data, with a lazily loaded realtime subscriber.
  - Responsive chrome in CSS, with `use(browser())` for browser-only chrome and the drawer closed from the navigation handler rather than an effect cleanup, since hidden routes stay mounted.
  - Persisted preferences restored before paint through one `'use client'` inline-script helper, with no `cookies()` read in the shell.
  - Theme: no flash, CSS instead of render branches, `color-scheme` and `themeColor`, and the `global-error` and `global-not-found` documents.
  - Heavy records as routes rather than dialogs, using intercepting routes.
  - UI kit boundaries, and guard tests for design rules that a check can enforce.
- `references/ux-patterns.md`: new section "URL state under prerendering and hidden routes".
- `SKILL.md`: a link from the page composition step, an index entry and two checklist items.
- `README.md`: a reference list entry.

`app-shell.md` links three references that companion PRs add: `references/authentication.md` (session reads, permission snapshot), `references/live-updates.md` (realtime refresh, assistant panel) and `references/config.md` (the CSP decision for inline scripts). Merge those first, or treat the links as forward references.

Closes #80
Closes #82
Closes #83
Closes #84
Closes #85
Closes #86
Closes #88
Closes #89
Closes #97
Closes #98
Closes #99
Closes #100
Closes #110
Closes #112

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01Y6yWNKkw6qWS6igVeaTc5W
