import assert from "@dashkite/assert"
import { test} from "@dashkite/amen"
import print from "@dashkite/amen-console"

import { Router } from "../src"
import scenarios from "./scenarios"

do ->

  router = Router.create()

  for route in scenarios.routes
    router.add route

  print await test "@dashkite/router", [

    test "pass", do ->
      for scenario in scenarios.pass
        test scenario.url, ->
          match = router.match scenario.url
          assert.equal true, match?
          assert.equal match.data, scenario.data
          assert.deepEqual match.bindings, scenario.bindings

    test "fail", do ->
      for scenario in scenarios.fail
        test scenario.url, ->
          match = router.match scenario.url
          assert.equal false, match?


  ]
