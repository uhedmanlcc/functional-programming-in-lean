-- An HTTP request begins with an identification of a HTTP method, such as GET or POST,
-- along with a URI and an HTTP version. Define an inductive type that represents an
-- interesting subset of the HTTP methods, and a structure that represents HTTP responses.
-- Responses should have a ToString instance that makes it possible to debug them. Use a type
-- class to associate different IO actions with each HTTP method, and write a test harness as an
-- IO action that calls each method and prints the result.

inductive HttpMethod where
  | GET
  | POST
  | PUT
  | DELETE

structure HttpResponse where
  statusCode : Nat
  body : String

instance : ToString HttpResponse where
  toString r := "Status: " ++ toString r.statusCode ++ ", Body: " ++ r.body

class HttpAction (m : HttpMethod) where
  run : IO HttpResponse

instance : HttpAction HttpMethod.GET where
  run := pure { statusCode := 200, body := "GET request completed" }

instance : HttpAction HttpMethod.POST where
  run := pure { statusCode := 201, body := "POST request completed" }

instance : HttpAction HttpMethod.PUT where
  run := pure { statusCode := 200, body := "PUT request completed" }

instance : HttpAction HttpMethod.DELETE where
  run := pure { statusCode := 204, body := "DELETE request completed" }

def testHarness : IO Unit := do
  let response ← HttpAction.run (m := HttpMethod.GET)
  IO.println response
  let response ← HttpAction.run (m := HttpMethod.POST)
  IO.println response
  let response ← HttpAction.run (m := HttpMethod.PUT)
  IO.println response
  let response ← HttpAction.run (m := HttpMethod.DELETE)
  IO.println response

#eval testHarness
