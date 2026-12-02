# Add authentication and proxy references

The skill linked the authentication guides but never said how an app with sign-in should shape its session read, where access is decided, what reaches the client, where the tenant lives, or what the proxy may do. Agents filled the gaps by awaiting access checks in layouts, storing the tenant in a cookie or header, shipping policy code to the client, and doing database work in the proxy. This adds two references that record those decisions and link the version-matched guides for the mechanics. Every rule was checked against the Next.js 16.5.0 bundled docs.

## Changes

- `references/authentication.md` (new): one `'use cache: private'` session read that joins the App Shell, with no tenant activity in it, a zero `stale` for expired or failed results, `io()` before clock reads even after `cookies()` and no refresh during render; a layout that may start the session promise for a provider but never awaits it; access decided in the data island, with a `fallback={null}` gate for pages without data and `forbidden()` after a cached session check; stale-tolerant reads and live writes for authorization; a one-tenant permission snapshot passed as a promise; only the session fields the client uses, with `experimental.taint` as a second layer; the tenant as a URL segment rather than a root param, keyed by slug or id; host-scoped flags precomputed into a hidden segment; the auth route group; sign-in and sign-out with document navigations, backed by the preserving UI state guide's note that `<Activity>` keeps local state across a user change, and forms keyed by user id where the identity changes without a reload; invalidation by who wrote the cookie; and one session-sync island that compares a claims fingerprint.
- `references/proxy.md` (new): synchronous in-memory work only, no request header for data a page reads with `headers()`, an explicit matcher that skips static files including the web app manifest, `Server-Timing` per step, session refresh only in the proxy with two safe shapes for prefetch requests and single-use refresh tokens, guards on `GET` and `HEAD` only, the proxy as a hint, and `waitUntil` treated as best-effort.
- `references/pages-suspense.md`: the layout-level Suspense section says a layout never awaits an access check before `children`, and links the new reference.
- `references/testing.md`: build the `instant()` test target with `exposeTestingApiInProductionBuild` gated on a test-only variable set for both `next build` and `next start`, never on a user-facing deploy.
- `SKILL.md`: the compose step links both references, the reference index lists them, and three checklist items cover layouts, client session data and the proxy.
- `README.md`: an "Authenticated apps" group in the reference list.

One correction to #67: Next.js strips its router headers such as `next-router-prefetch` from `request.headers` inside the proxy, so the reference detects prefetches with the matcher's `has` and `missing` conditions or browser headers such as `Sec-Purpose`.

Closes #39
Closes #40
Closes #44
Closes #45
Closes #46
Closes #48
Closes #66
Closes #67
Closes #68
Closes #77
Closes #102
Closes #103
Closes #104
Closes #105
Closes #106

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01Y6yWNKkw6qWS6igVeaTc5W
