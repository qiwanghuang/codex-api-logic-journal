# Java / Kotlin Route Patterns

Search patterns:

```text
@RestController
@Controller
@RequestMapping
@GetMapping
@PostMapping
@PutMapping
@PatchMapping
@DeleteMapping
@Path
@GET
@POST
@PUT
@PATCH
@DELETE
@Route
route(
```

Common frameworks:

- Spring MVC / Spring Boot
- JAX-RS / Jersey / RESTEasy
- Quarkus
- Micronaut
- Ktor
- Vert.x

Trace pattern:

```text
Controller/Resource/Route -> Service/Application -> Domain -> Repository/Mapper/Client -> DB/Event/External API
```

Also inspect validation annotations, exception handlers, filters/interceptors, security config, and serializers.
