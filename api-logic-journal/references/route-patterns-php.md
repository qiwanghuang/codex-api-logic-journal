# PHP Route Patterns

Search patterns:

```text
Route::get(
Route::post(
Route::put(
Route::patch(
Route::delete(
#[Route(
@Route(
$app->get(
$app->post(
```

Common frameworks:

- Laravel
- Symfony
- Slim

Trace pattern:

```text
Route -> Controller/action -> Service/domain -> Model/repository/client/event -> Resource/response
```

Also inspect form requests, validators, policies, middleware, resources/serializers, and exception handlers.
