import { match } from "@dashkite/url-codex"

Assert =

  available: ( router, route ) ->
    if router.exists route
      throw new Error "url-router:
        route with template
        [ #{ route.template } ]
        already exists"

class Route

  @make: ( description ) -> new Route description

  constructor: ({ @template, @data }) ->

class Router

  @create: -> new Router
  @make: -> new Router

  constructor: -> @routes = []

  find: ( route ) ->
    @routes.find ({ template }) -> 
      template == route.template

  exists: ( route ) -> ( @find route )?

  append: ( route ) -> 
    Assert.available @, route
    @routes.push Route.make route

  prepend: ( route ) -> 
    Assert.available @, route
    @routes.unshift Route.make route
  
  # convenience / backward compatibility
  add: ( route ) -> @append route

  match: ( url ) ->
    for { template, data } in @routes
      if ( bindings = match template, url )?
        return { template, data, bindings }
    return undefined

export { Router }
