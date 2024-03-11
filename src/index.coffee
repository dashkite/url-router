import { match } from "@dashkite/url-codex"

Assert =

  available: ( router, route ) ->
    if router.exists route
      throw new Error "url-router:
        route with template
        [ #{ route.template } ]
        already exists"

class Route

  @create: ( description ) -> new Route description

  constructor: ({ @template, @data }) ->

class Router

  @create: -> new Router

  constructor: -> @routes = []

  find: ( route ) ->
    @routes.find ({ template }) -> 
      template == route.template

  exists: ( route ) -> ( @find route )?

  append: ( route ) -> 
    Assert.available @, route
    @routes.push Route.create route

  prepend: ( route ) -> 
    Assert.available @, route
    @routes.unshift Route.create route
  
  # convenience / backward compatibility
  add: ( route ) -> @append route

  match: ( url ) ->
    for { template, data } in @routes
      if (bindings = match template, url)?
        return { data, bindings }
    return undefined

export { Router }
