# url-router

*Match and destructure URL templates*

[![Hippocratic License HL3-CORE](https://img.shields.io/static/v1?label=Hippocratic%20License&message=HL3-CORE&labelColor=5e2751&color=bc8c3d)](https://firstdonoharm.dev/version/3/0/core.html)

The url-router library matches incoming URLs against predefined templates and extracts structured data.

## Features

- Match complex URL templates effectively.
- Extract path segments and query parameters as structured data.
- Attach arbitrary metadata or handler functions to routes.
- Prioritize routes predictably using append and prepend methods.

## Installation

```bash
pnpm install @dashkite/url-router
```

## Usage

Create a router, add templates with associated data, and then match incoming URLs to resolve the appropriate data and extract template bindings.

```coffee
import { Router } from "@dashkite/url-router"

router = Router.create()

router.add
  template: "/blog/posts/{key}?{token}"
  data: pages.edit

match = router.match "/blog/posts/my-first-post?token=miukhuJIguMjq5rXZzslww"

assert.equal match?.data, pages.edit
assert.deepEqual match?.bindings,
  key: "my-first-post"
  token: "miukhuJIguMjq5rXZzslww"
```

## Other Resources

- [Usage Guides](docs/recipes.md)
- [Reference API](docs/reference.md)
- [Technical Notes](docs/technical-notes.md)
- [Testing](docs/testing.md)
