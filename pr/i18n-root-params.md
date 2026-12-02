# Add an i18n reference for locales and root params

The skill never covers locales, so agents fall back to the classic next-intl setup: a pass-through layout above `[locale]`, `setRequestLocale` on every page, and a catalog serialized into every document. Under Cache Components each of those costs the static shell or the root param. This adds one reference for apps with a dynamic locale segment and a short pointer for not-found handling. It is checked against the Next.js 16.5.0 docs.

## Changes

- `references/i18n.md` (new): the root layout inside the locale segment with no layout above it; resolving the locale once in the request config; `unstable_rethrow` before a header or cookie fallback; a table of prefix modes and their proxy and redirect costs; keeping the client catalog out of the RSC payload; root `generateStaticParams` as a build-cost decision with a build-scope switch, a placeholder value, and a note that `dynamicParams` is not available under Cache Components; the split between `global-not-found.tsx`, per-shell `not-found.tsx` with a `[...rest]` catch-all, and the root `not-found.tsx`, with one shared not-found component kept a Server Component because each `not-found.tsx` ships with every route under its segment.
- `references/pages-suspense.md`: one bullet under the `notFound()` notes pointing at that split.
- `SKILL.md`: the reference in the index and the compose step, and one checklist item (no layout above the locale segment, no `setRequestLocale`, `unstable_rethrow` in every root param fallback).
- `README.md`: the reference in the list.

Closes #58
Closes #59
Closes #60
Closes #61
Closes #62
Closes #63
Closes #65

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01Y6yWNKkw6qWS6igVeaTc5W
