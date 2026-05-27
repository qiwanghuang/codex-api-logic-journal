# Endpoint Logic Document Template

Use this template for every endpoint document. Keep sections even when empty; write `None`, `Unknown`, or `Unverified` explicitly.

````markdown
# METHOD /path-or-event-name

## 1. Endpoint Identity

- Type:
- Method/Event/Operation:
- Path/Topic/Name:
- Business owner/module:
- Primary caller:
- Current status:

## 2. Business Purpose

Explain what business problem this endpoint solves and when callers use it.

## 3. Implementation Entry

| Layer | File/Method | Notes |
| --- | --- | --- |
| Route/Controller/Handler |  |  |
| Service/Domain |  |  |
| Repository/DAO/Mapper |  |  |
| DTO/Schema |  |  |
| External client/event |  |  |

## 4. Request Contract

### Path Parameters

| Field | Type | Required | Validation | Description |
| --- | --- | --- | --- | --- |

### Query Parameters

| Field | Type | Required | Default | Validation | Description |
| --- | --- | --- | --- | --- | --- |

### Headers

| Field | Required | Description |
| --- | --- | --- |

### Body / Payload

| Field | Type | Required | Validation | Description |
| --- | --- | --- | --- | --- |

## 5. Response Contract

### Success Response

```json
{}
```

### Field Notes

| Field | Type | Nullable | Source | Description |
| --- | --- | --- | --- | --- |

## 6. Business Flow

1. 
2. 
3. 

## 7. Core Business Rules

- 

## 8. Data Reads And Writes

| Target | Operation | Condition | Notes |
| --- | --- | --- | --- |

## 9. Auth, Tenant, And Permissions

- Authentication:
- Tenant isolation:
- Permission checks:
- Ownership checks:

## 10. Error And Exception Handling

| Scenario | Trigger | Behavior/Error | Notes |
| --- | --- | --- | --- |

## 11. Async Events And Side Effects

| Type | Name/Topic/Event | Payload Summary | Trigger |
| --- | --- | --- | --- |

## 12. Transactions And Consistency

- Transaction boundary:
- Idempotency:
- Retry/compensation:
- Partial success behavior:

## 13. Observability And Troubleshooting

- Logs:
- Metrics/traces:
- Common failure points:
- Useful breakpoint locations:

## 14. Compatibility Notes

- Deprecated fields:
- Temporary compatibility fields:
- Frontend migration notes:
- Backward compatibility risks:

## 15. Recent Changes

| Date | Change | Code References |
| --- | --- | --- |
````
