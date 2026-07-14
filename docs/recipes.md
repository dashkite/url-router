# Usage Guides

## Basic Routing

To handle basic URL routing, the developer creates a router instance and adds routes. 
A route consists of a template string and arbitrary data (such as a handler function or component) to associate with that template.
The library matches incoming URLs against these templates, allowing you to resolve the appropriate route data and extract dynamic segments.

```coffee
import { Router } from "@dashkite/url-router"

router = Router.create()

router.add
  template: "/foo/bar"
  data: myHandler

match = router.match "/foo/bar"
```

## Extracting Dynamic Segments

To extract dynamic information from URLs, use curly braces within your template strings to define bindings.
The router captures the matched values from the URL path and provides them in the `bindings` object.

```coffee
router.add
  template: "/users/{id}/profile"
  data: userProfileHandler

match = router.match "/users/42/profile"
# match.bindings.id is "42"
```

## Parsing Query Parameters

To capture query parameters, specify them in the template using the `?{key}` syntax.
The router extracts the values of these parameters from the URL's query string and includes them in the bindings.

```coffee
router.add
  template: "/search?{query}&{page}"
  data: searchHandler

match = router.match "/search?query=hello+world&page=2"
# match.bindings.query is "hello+world"
# match.bindings.page is "2"
```

## Controlling Route Priority

When multiple route templates could potentially match the same URL, the router evaluates them in the order they were registered. 
To ensure a specific route evaluates before others, the developer uses the `prepend` method. Conversely, to evaluate a route after all existing routes, the developer uses the `append` method. Note that `add` acts as an alias for `append`.

```coffee
# Register a general catch-all route at the end of the routing table
router.append
  template: "/files/{path}"
  data: catchAllHandler

# Register a more specific route at the beginning to ensure it matches first
router.prepend
  template: "/files/images/{name}"
  data: imagesHandler

# /files/images/logo.png matches the prepended route first
```

## Managing Existing Routes

Before registering a new route, the developer might need to verify if an identical template already exists to avoid throwing an availability error. 
The router provides the `exists` method to return a boolean indicating presence, and the `find` method to retrieve the actual route object.
These methods check for exact template string equality.

```coffee
routeDef =
  template: "/api/status"
  data: statusHandler

unless router.exists routeDef
  router.append routeDef

# Retrieve the existing route if needed
existingRoute = router.find routeDef
```
