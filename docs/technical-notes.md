# Technical Notes

### Template Matching and Destructuring

The url-router relies on the `@dashkite/url-codex` library under the hood to handle the actual template matching and destructuring logic. The router acts as a higher-level stateful manager that orchestrates these templates, resolving URLs to specific data payloads while preventing duplicate route registrations.

### Route Uniqueness

The router enforces route uniqueness based solely on the exact string value of the template. Adding a route with a template that already exists will result in an error to prevent ambiguous matching behavior and ensure deterministic routing.
