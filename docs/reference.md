# Reference API

## Router

### Router.create

$create: \to router$

Creates and returns a new instance of the Router class.

### Router.make

$make: \to router$

An alias for `create`. Creates and returns a new instance of the Router class.

### find

$find: route \to route$

Locates an existing route within the router based on its template. Returns the matching route object or undefined.

### exists

$exists: route \to boolean$

Determines if a route with the specified template already exists within the router.

### append

$append: route \to \emptyset$

Appends a new route to the end of the routing table. If a route with the same template already exists, it throws an error.

### prepend

$prepend: route \to \emptyset$

Prepends a new route to the beginning of the routing table, giving it higher matching priority. If a route with the same template already exists, it throws an error.

### add

$add: route \to \emptyset$

A convenience method that functions as an alias for `append`, adding a new route to the end of the routing table.

### match

$match: url \to match$

Evaluates a given URL against the registered routes in priority order. Returns a match object containing the matched template, associated data, and extracted bindings if successful; otherwise, returns undefined.
