import { match } from "@dashkite/url-codex"

class Route

  @create: (description) -> new Route description

  constructor: ({@template, @data}) ->

class Router

  @create: -> new Router

  constructor: -> @routes = []

  add: (route) -> @routes.push Route.create route

  prepend: ( route ) -> @routes.unshift Route.create route

  match: (url) ->
    for { template, data } in @routes
      if (bindings = match template, url)?
        return { data, bindings }
    return undefined

export { Router }
