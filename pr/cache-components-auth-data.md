# Cache Components data layer for signed-in apps

Apps with a session hit private caches, auth clients and invalidation in ways the references do not cover yet, and two rules contradicted each other for private entries. This adds those decisions for Next.js 16.5.0, checked against its bundled docs.

## Changes

- `references/cache-components.md`
  - Replaces the per-user rule with a choice between shared `'use cache'` and `'use cache: private'` that depends on what the read uses and where it may be stored. This removes the conflict with the instant-route guidance.
  - New "Private caches" section. A private entry is not stored on the server between production requests, and `next dev` differs. Only `stale` applies, and every preset, `'max'` included, has 5 minutes. The 30 second and 5 minute thresholds decide the stage, and the route takes its shortest entry. A nested `cacheLife` keeps the shorter value. Private caches don't nest, and `React.cache` is isolated per scope. A `redirect()` for an ended session may stay in the session read, as the auth guide shows, while `notFound()` and `forbidden()` are decided by the uncached caller. A failed session gets `stale` of 0.
  - New "Data clients inside a cache scope" section. A server client in a cache scope doesn't persist sessions or start refresh timers. Claims are read without refreshing in render, so the refresh happens in the proxy. Cached loaders return results instead of throwing typed errors. `cacheSignal()` is passed to clients that accept one.
  - New "Keep what crosses to the client small" section. Props are serialized twice with the inlined runtime prefetch.
  - `io()` before session code that reads the clock, placed in the uncached caller, and not `connection()`.
  - Notes that the `cacheLife('max')` lifetime rule applies to shared entries only.
  - Invalidation: `revalidateTag(tag, { expire: 0 })` for webhooks, plus a "Who sees the change" breakdown. The acting tab needs no `router.refresh()` after an action that updated its tags. Other sessions need a signal followed by a throttled refresh. Database-driven changes need a webhook leg and a realtime leg.
- `references/queries-actions.md`
  - New "Round trips" section: one payload read per Suspense island, started next to the session read. It also lists the four numbers to count and says to measure on `next start`.
  - Tags at scale: tenant-scoped builders, tags for joined domains, and one agreement unit test.
- `references/instant-navigation.md`: a new section with the four-stage table (static shell, App Shell, per-link prefetch, navigation) and where each read belongs. It uses the stable `prefetch()` and `navigation()` names.
- `references/pages-suspense.md`: the HTTP status of `notFound()`, `forbidden()` and `unauthorized()` once streaming has started, and why a 200 is usually the right trade.
- `SKILL.md`: the `cacheLife('max')` checklist item now covers shared reads only. New checklist items cover private `stale`, render stages, payload reads per island, no client refresh after a tagged action, and tenant-scoped tags.

Session shape, access decisions, tenancy and the proxy are left to a separate PR that adds `references/authentication.md`. This PR does not link to that file.

Next.js 16.5.0 notes: the thrown-error rule, the `io()` clock rule and the shortest-`cacheLife` rule now cite the 16.5 docs that state them. The invalidation section says which Server Action call clears the client's prefetched routes (`updateTag()` does, `revalidateTag(tag, 'max')` does not). The stage table allows for `prefetch="navigation"` links, which load `navigation()`-gated content before the click.

Closes #38
Closes #41
Closes #42
Closes #43
Closes #47
Closes #49
Closes #78
Closes #79

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01Y6yWNKkw6qWS6igVeaTc5W
