# Add live updates and assistant references

`updateTag()` and `refresh()` reach only the browser that ran the action. Two parts of a large app are missing from the skill: showing other people's changes on open pages, and an AI chat that follows the user across routes. This PR adds two references for them and a chat-testing section. It targets Next.js 16.5.0 and its bundled docs.

## Changes

- `references/live-updates.md` (new):
  - Realtime messages are signals on a private per-user, per-tenant channel and never carry row data.
  - On a signal, the component refetches its own small read, with bursts coalesced. After a reconnect it reconciles once, applying the provider's replay when one is available.
  - Own echoes are dropped by mutation id.
  - Route refreshes are scoped through a route-to-domain map with dirty domains. They are throttled per tab and skipped while the tab is hidden or a field has focus. A dirty route refreshes on navigation to it.
  - Subscriptions survive hidden `<Activity>` routes: they are ref-counted or lingered, cleanup does not reset state received while hidden, auth is refreshed before a rejoin, and the subscriber is lazy-loaded.
  - In the notification center, the bell shows a count, the list loads on first open through a GET route or a client data library, and the row component is shared with the page.
- `references/assistant.md` (new):
  - The full-page chat and the side panel share one chat runtime. The full-page chat is a persistent split layout.
  - The panel is a light shell in the layout. The chat runtime loads through `next/dynamic` on first open, with one loader shared by the trigger's hover and focus preload; `ssr: false` only when a module reads `window` on import.
  - The panel stays mounted across navigations in a hidden `<Activity>`, with its state in a store outside effects and no unconditional reset in effect cleanup.
  - The host context is split into three, with a commit-count test.
  - Pages publish context through a client hook, with capped segments and a snapshot taken on send. The server re-checks every id.
  - The chat streams through a Route Handler because Server Actions dispatch one at a time. Answers that outlive `maxDuration` or must survive a crash run as a durable background job. The client sends only the latest message, and compression is handled for the stream. Heavy renderers load lazily behind an error boundary.
  - A tool write calls `revalidateTag(tag, { expire: 0 })`, which does not refresh an open page's client cache, so it names the domains it changed and the page behind the panel refreshes through the live-updates map.
- `references/testing.md`: a "Chat UI" section that tests against scripted streams instead of a model, with `createChat` from `@shadcn/helpers/ai-sdk` as one helper.
- `SKILL.md`: index entries and pointers from workflow step 7.
- `README.md`: reference list entries.

Closes #91
Closes #92
Closes #93
Closes #94
Closes #95
Closes #96
Closes #107
Closes #108
Closes #109
Closes #111

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01Y6yWNKkw6qWS6igVeaTc5W
