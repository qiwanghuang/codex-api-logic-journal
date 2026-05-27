# Rust Route Patterns

Search patterns:

```text
Router::new
.route(
get(
post(
put(
patch(
delete(
#[get(
#[post(
web::resource
service(
```

Common frameworks:

- Axum
- Actix Web
- Rocket
- Warp

Trace pattern:

```text
Router/macro route -> Handler -> Service/domain -> Repository/client/event -> Response type
```

Also inspect extractors, request/response structs, middleware/layers, error enums, and state injection.
