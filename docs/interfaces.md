# URL Router Interfaces

This document defines the architectural boundaries for `@dashkite/url-router`.
For complete signatures and parameter descriptions, read [Reference](reference.md) and [README](../README.md).

## Public Interface

The public interface contains the `Router` class exported to external consumers via `@dashkite/url-router` and the `@dashkite/url-router/*` module subpath mapping.
Callers and incoming URL strings or route descriptors at this boundary are untrusted.
Public entry points MUST validate route uniqueness and URL template syntax (delegating template parsing and destructuring to `@dashkite/url-codex`), failing fast by throwing an `Error` when a duplicate route template or malformed template is supplied.

- **Router Factory and Table Management ([`Router`](reference.md#router))**:
  - [`Router.create`](reference.md#routercreate) and [`Router.make`](reference.md#routermake): Static factory methods instantiating an empty `Router` routing table.
  - [`find`](reference.md#find): Searches the routing table for a registered route matching `route.template`, returning the stored `Route` record (`{ template, data }`, an implicit boundary type) or `undefined`.
  - [`exists`](reference.md#exists): Returns a boolean indicating whether a route with `route.template` is already registered.
  - [`append`](reference.md#append) and [`add`](reference.md#add): Validate that `route.template` is not already present (throwing an `Error` on duplicate templates) and append a new `{ template, data }` route entry to the end of the priority list.
  - [`prepend`](reference.md#prepend): Validates that `route.template` is not already present (throwing an `Error` on duplicate templates) and inserts a new `{ template, data }` route entry at the front of the priority list for highest matching precedence.
  - [`match`](reference.md#match): Evaluates a candidate URL string against registered routes in priority order via `@dashkite/url-codex`, returning `{ template, data, bindings }` for the first matching route or `undefined` when no template matches.
- **Module Subpath Wildcard (`@dashkite/url-router/*`)**:
  - Exposes compiled modules under `src/` (such as `@dashkite/url-router/index`) for direct subpath imports in browser and Node.js runtimes.

## Boundary Evolution

Boundaries are fluid during active development.
Authors MAY adjust boundaries between internal and public categories provided they update the Contract Triad in lockstep:
1. Update Code: Add boundary precondition validation when promoting an internal symbol to public, or remove redundant defensive guards when demoting a public symbol to internal.
2. Update Tests: Add or update boundary rejection tests and postcondition assertions in the corresponding test module.
3. Update Documentation: Update both `docs/interfaces.md` and `docs/reference.md`.
