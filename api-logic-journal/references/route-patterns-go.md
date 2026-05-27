# Go Route Patterns

Search patterns:

```text
router.GET(
router.POST(
router.PUT(
router.PATCH(
router.DELETE(
r.Get(
r.Post(
http.HandleFunc(
mux.HandleFunc(
app.Get(
app.Post(
Group(
Handle(
```

Common frameworks:

- Gin
- Echo
- Fiber
- Chi
- Gorilla Mux
- net/http

Trace pattern:

```text
Route registration -> Handler -> Service/usecase -> Repository/client/event -> Response writer
```

Also inspect middleware, binding/validation structs, context values, and error response helpers.
