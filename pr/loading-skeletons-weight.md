# Cover loading states, skeleton weight and prefetch budgets

These rules come from moving a large multi-tenant app onto this architecture. They cover where loading states go wrong at scale: skeletons that are sent several times per document, fallbacks that hide stable chrome, skeleton imports that pull heavy client modules into a loading segment, and viewport prefetches that download other routes' JavaScript before any click. The guard tests and the simulated-delay check keep these rules in place after review. The text targets Next.js 16.5.0 and is checked against its bundled docs.

## Changes

- `SKILL.md`: invariant 6 allows a sibling skeleton file for a heavy client module. The verify step mentions guard tests. Four new checklist items cover skeleton levels, value-only skeletons, skeleton imports and the prefetch list.
- `references/components.md`: heavy client modules keep their skeleton in a sibling server file, and the "different file" smell is narrowed to match. Forms and detail pages paint stable chrome and skeleton only the values. A new checklist item treats skeleton markup as document weight. A server module imports one client component, not a whole feature, and client code under persistent layouts gets a budget. Lazy loading follows the 16.5 "Choosing what to lazy load" table, including `use(browser())`. A short list of prerender and hidden-route pitfalls is added.
- `references/pages-suspense.md`: a shaped `loading.tsx` for cold navigations into dynamic routes. It shares the page's skeleton, and a page with one matching island drops its own boundary. Also new: children go into one tree, not into both the fallback and the resolved content; one skeleton per boundary level; warm navigations paint cached content without remounting the boundary; and a CLS note on skeleton weight.
- `references/instant-navigation.md`: a "Budget viewport prefetches" section with three tiers (viewport, intent, `prefetch={true}`), one intent-link component and a counted viewport list. Intent prefetch from code uses the public `router.prefetch(href, { kind: 'full' })`, and a row the user is about to open can upgrade to `'navigation'`, with its per-user server cost stated.
- `references/testing.md`: proving instant navigation under a simulated data delay (time to commit, no retries, a negative control), and a list of guard tests that read the source tree. It explains why the delay belongs in the data client rather than `page.route()`, which makes `next dev` skip validation, and how the delay complements `instant()` and its limitations.

Closes #30
Closes #31
Closes #32
Closes #33
Closes #34
Closes #35
Closes #36
Closes #37
Closes #50
Closes #51
Closes #81
Closes #87
Closes #90

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01Y6yWNKkw6qWS6igVeaTc5W
