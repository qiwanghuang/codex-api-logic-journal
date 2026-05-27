# .NET Route Patterns

Search patterns:

```text
[ApiController]
[Route(
[HttpGet
[HttpPost
[HttpPut
[HttpPatch
[HttpDelete
MapGet(
MapPost(
MapPut(
MapPatch(
MapDelete(
```

Common frameworks:

- ASP.NET Core MVC
- ASP.NET Core Minimal APIs

Trace pattern:

```text
Controller/Minimal API -> Service/application -> Repository/DbContext/client/event -> ActionResult/DTO
```

Also inspect model binding, data annotations, filters, middleware, authorization policies, and exception middleware.
