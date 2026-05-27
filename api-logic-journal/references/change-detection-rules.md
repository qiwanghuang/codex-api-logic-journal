# Change Detection Rules

Update endpoint logic docs when a code change affects an external contract or behavior.

## Always Update

- New, deleted, renamed, or moved endpoint.
- HTTP method, path, topic, event, operation name, route group, or version changed.
- Request field added, removed, renamed, type-changed, default-changed, or validation-changed.
- Response field added, removed, renamed, type-changed, nullability-changed, or nesting-changed.
- Error code, exception message, status code, timeout behavior, retry, fallback, or compensation changed.
- Auth, tenant isolation, role/permission, ownership, rate limit, or feature flag changed.
- Business status transitions, idempotency, partial-success handling, or transaction boundary changed.
- Database, cache, object storage, file, search index, or external service side effect changed.
- MQ, WebSocket, webhook, callback, scheduled job, or async event payload/timing changed.

## Often Update

- Service/domain code changed under a route handler.
- DTO/entity/schema/serializer changed.
- Mapper/query changed and the endpoint uses it.
- Frontend API client changed and implies backend contract expectations.
- Tests or fixtures changed endpoint examples.

## Usually Do Not Update

- Formatting-only changes.
- Internal refactors with identical input, output, side effects, and errors.
- Dead code changes not reachable from an endpoint.
- Test-only changes that do not alter documented behavior.

When unsure, document the suspected endpoint impact as `Unverified` in the final response rather than silently skipping it.
