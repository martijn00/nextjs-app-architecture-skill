# Bring the skill current with Next.js 16.5

This update brings the skill up to date with Next.js 16.5.0, which is what it was checked against. It also fixes the docs links, adds a config baseline and says which official Next.js skills cover the work this skill leaves out. Every API name, default and option was checked against the docs bundled with 16.5.0 (`node_modules/next/dist/docs/app/...`) and against `next/dist/server/config-shared.js`.

## Changes

- `SKILL.md`
  - Adds a "Verified against Next.js 16.5.0" line and a rule for marking version-specific pitfalls.
  - Adds a links convention: a `nextjs.org/docs` link is a stable API whose bundled copy (16.5 layout, `app/...`, with `llms.txt` and `messages/`) is the source of truth; an API without a docs page is named experimental or unstable with no link.
  - Prerequisite: `next dev` manages the `AGENTS.md` block from 16.5 (`agentRules`), and the `agents-md` codemod is rerun after an upgrade.
  - Adds a "Use with" section covering the adoption and optimizer skills, `next-performance`, `next-dev-loop`, `next upgrade --agent` and `next upgrade --ci`.
  - Verification step: when to run the optimizer skills, how to compare `next analyze --snapshot` captures, judging loading sequences on a warm reload (DevTools Cache entry), and Request Insights for slow requests in development.
  - Checklist: uses the stable gate names and adds a `redirects()` item.
  - Adds `config.md` to the reference index.
- `references/config.md` (new)
  - The baseline: `cacheComponents`, `partialPrefetching`, `reactCompiler`, `typedRoutes` and `experimental.authInterrupts`.
  - Flags already on by default in 16.5.0, which should not be set again, including `durableUseCacheEntries` (on in 16.5, undocumented, and at odds with the caching guide on entries surviving a deploy) and the opt-in `requestInsights`.
  - Route segment exports Cache Components does not support (`dynamic`, `dynamicParams`, `revalidate`, `fetchCache`, `runtime`).
  - A comment on every flag that differs from its default.
  - `ignoreBuildErrors` only when typecheck runs as its own CI gate, and the Turbopack build cache in CI.
  - CSP options: a nonce makes the route dynamic; the alternatives are a static header, SRI and inline-script hashes, or before-paint scripts as static files.
  - The cost of `inlineCss`.
- `references/instant-navigation.md`
  - Uses the stable `prefetch()` and `navigation()` names, with the old `unstable_` names kept as a migration note.
  - Both flags are the default configuration; the per-route `prefetch = 'partial'` export is only the incremental path.
  - New `ensureStatic` section: how levels combine across layouts, `'navigation'` only on fully static routes, and no `instant = true`.
  - New "Name the stage a link prefetches" section for the 16.5 `<Link prefetch="shell" | "prefetch" | "navigation">` values and `router.prefetch(href, { kind })`: a plain `router.prefetch` loads only the App Shell, `"navigation"` is a per-user server render when deferred content reads request data, the hover upgrade `prefetch={active ? 'navigation' : true}`, and how it combines with `ensureStatic`.
  - The `navigation()` gate now allows for a `prefetch="navigation"` link loading deferred content before the click.
  - `router.experimental_prepare()` (`experimental.prepareNavigation`) stays marked experimental; it has no docs page in 16.5.0.
  - `instant`: a layout's `instant = false` does not switch off validation for its child pages, and a `'use client'` page needs a Server Component page to export it.
- `references/cache-components.md`: the model section now says Cache Components and Partial Prefetching are one model. `partialPrefetching` must be set explicitly, and both turn on everywhere in the next major release.
- `references/pages-suspense.md`
  - Typed hrefs: pass the type argument when the href is already typed.
  - Route type literals leave out route groups (`LayoutProps<'/'>` for `app/(marketing)/layout.tsx`).
  - `unstable_paramMatching` as an unstable, undocumented 16.5 export under `generateStaticParams`.
  - Static aliases go in `redirects()`, not in a page that only calls `redirect()`.
- `references/example.md`: lists what next-beats does not cover.
- `references/ux-patterns.md`: the search-form prefetch uses `router.prefetch(href, { kind: 'full' })`, since a plain call loads only the App Shell in 16.5.
- `references/testing.md`: uses the stable gate name.
- All references, `README.md` and `metadata.json`
  - Stable API links now point at `nextjs.org/docs`. Every one of them exists in the 16.5.0 bundled docs.
  - Two broken anchors are fixed: `route-aware-type-helpers` and `wait-for-the-navigation`.
  - `single-page-applications.md` now follows the same convention.

Closes #26
Closes #27
Closes #28
Closes #29
Closes #52
Closes #53
Closes #54
Closes #55
Closes #57
Closes #64
Closes #69
Closes #75
Closes #76
Closes #101
Refs #56

#55 is closed by dropping the watch list: the 16.5.0 docs ship the prefetch values, and they do not document the other watched items (Flight as data, a removed static stage, the root param fixes, the faster proxy), so the skill no longer states them. #56 is left open because its proposed CI check, which would fail on preview links outside an allowlist, is not added here; the repo has no CI yet.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01Y6yWNKkw6qWS6igVeaTc5W
