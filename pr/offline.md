# Add an offline reference for connectivity, service workers and retried writes

The skill covers pending and optimistic UI but not a lost connection. This adds one reference that separates the three offline layers and records the decisions a signed-in app needs: safe retried writes under `experimental.useOffline`, a service worker cache policy that never stores private data, and how a new build reaches an open tab. It also adds offline-aware UI patterns and offline tests against a production build. Mechanics stay in the bundled offline support, `useOffline` and PWA docs. It is checked against the Next.js 16.5.0 docs, where `useOffline` is still experimental.

## Changes

- `references/offline.md` (new): the connectivity, service worker and local data layers; submission keys for writes that `useOffline` replays; pausing auth refresh and realtime while offline; the service worker cache policy for signed-in apps, including the six-part `/_next/static` rule and its known gap; update prompts that reload the document, `skipWaiting` only when nothing stored belongs to one build, one worker per scope, the PWA guide's `no-cache, no-store, must-revalidate` header for the worker script, and no registration under `next dev`.
- `references/ux-patterns.md`: "A lost connection", with one polite status banner per shell, an offline variant of a fallback, held submits that say they are waiting, `useOffline()` being false on the server and before hydration, and `useSyncExternalStore` with a server snapshot for any other changing browser value.
- `references/testing.md`: "Offline", with the steps to test against `next build` and `next start`.
- `references/queries-actions.md`: one sentence pointing the action steps at submission keys.
- `SKILL.md`: the workflow's interaction step, the reference index and one checklist item.
- `README.md`: the reference list.

Closes #70
Closes #71
Closes #72
Closes #73
Closes #74

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01Y6yWNKkw6qWS6igVeaTc5W
