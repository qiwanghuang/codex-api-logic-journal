---
name: api-logic-journal
description: Maintain one Markdown document per web API endpoint for projects in any language or framework. Use after Codex modifies, reviews, or audits backend code to detect new or changed HTTP, WebSocket, RPC, GraphQL, serverless, route-handler, controller, router, handler, request/response DTO, validation, error handling, persistence, async event, or business-flow behavior, then create or update detailed endpoint logic documents for developer handoff, onboarding, and troubleshooting.
---

# API Logic Journal

## Purpose

Create and maintain one Markdown document per externally callable API endpoint. Capture runtime truth from code: route, request/response shape, business flow, data access, errors, async events, side effects, and recent changes.

Use this skill after code changes or reviews. Always decide whether the change affects API-facing behavior; if yes, update the matching endpoint documents.

## Workflow

1. Inspect the change set with `git status --short`, `git diff --name-only`, and targeted `git diff`.
2. Detect the project stack from manifests and source patterns. Read `references/stack-detection.md` only if the stack is not obvious from local files already inspected.
3. Find added or changed endpoints. Include indirect changes where a service/DTO/schema/error/DB/async change affects an endpoint even if the route file did not change.
4. If route discovery needs framework-specific help, read only the single matching `references/route-patterns-*.md` file.
5. Trace each affected endpoint from entry point through service/domain/repository/mapper/client/event code.
6. Decide whether an endpoint document must be created or updated. Read `references/change-detection-rules.md` only when the impact is uncertain or indirect.
7. Locate or create the endpoint document under the project API logic docs directory.
8. Read only the endpoint template for the selected output language, and only after an endpoint document update is needed.
9. Update only documents whose endpoint behavior changed. Preserve unrelated hand-written context.
10. Report created/updated docs, suspected but unconfirmed endpoint impacts, and validation that could not run.

## Progressive Loading Rules

Keep context usage low:

- Do not read every file under `references/`.
- Do not read endpoint templates before confirming that an endpoint document needs to be written.
- Read only one route-pattern reference for the detected stack.
- Skip `references/change-detection-rules.md` when the diff clearly does not affect API-facing behavior.
- Prefer targeted `rg`, `git diff`, and small file ranges over broad file reads.
- Use `scripts/endpoint_slug.py` without reading it when only a stable filename is needed.

## Documentation Location

Prefer an existing project convention. Search first for `docs/api-logic`, `docs/api`, `api-docs`, `接口`, or similar.

If no convention exists, use:

```text
docs/api-logic/
```

Use one file per endpoint:

```text
{METHOD}__{path-slug}.md
```

Examples:

```text
GET__dp-session-sessionId-canvas.md
POST__api-users-userId-orders.md
WS__detailpage-node-image-results-changed.md
GRAPHQL__mutation-createOrder.md
```

Use `scripts/endpoint_slug.py` when a stable filename is useful.

## Output Language

Choose the endpoint document language before writing:

1. If the user explicitly requests a language, use that language.
2. Otherwise, use the language of the current user request. If the user writes in Chinese, write endpoint documents and the final summary in Chinese.
3. If updating an existing endpoint document, preserve that document's current language unless the user asks to change it.
4. If the user language is unclear, follow the dominant language of project instructions and existing docs such as `AGENTS.md`, `README`, `docs/`, `接口`, or existing `docs/api-logic/` files.
5. If no signal is available, default to English.

Preserve code identifiers, HTTP methods, paths, field names, enum values, table names, and error codes exactly as they appear in code. Translate explanatory prose, section headings, and notes.

## What Counts As An Endpoint

Document any externally callable contract:

- HTTP endpoints
- WebSocket events
- GraphQL queries/mutations/subscriptions
- RPC/gRPC methods
- serverless functions
- framework route handlers
- webhook receivers
- message/event payloads that frontends or external services consume

## Change Detection Rules

Read `references/change-detection-rules.md` only when deciding an uncertain or indirect API impact.

Update docs for changes to:

- route path, method, topic, event, operation name, or handler
- request params, headers, body, DTO/schema, validation, defaults
- response fields, nullability, nesting, examples, compatibility fields
- business rules, state transitions, permissions, idempotency, transactions
- database/cache/file/object-storage reads or writes
- MQ/WebSocket/event payloads or timing
- downstream service calls
- error codes, exception messages, retries, fallbacks, compensation

## Endpoint Document Content

After confirming that an endpoint document must be created or updated, read the template that matches the selected output language:

- Chinese: `references/endpoint-doc-template.zh-CN.md`
- English: `references/endpoint-doc-template.md`

Every document should include:

- endpoint identity and business purpose
- current implementation entry and source references
- request structure
- response structure
- business flow
- core rules and invariants
- data reads/writes
- auth and permission behavior
- exceptions and business errors
- async events, jobs, callbacks, WebSocket, MQ
- transaction/consistency behavior
- observability and troubleshooting notes
- recent change log

Prefer concrete file paths and method names. Include line numbers when cheap to verify.

## Stack Adaptation

Do not assume Spring Boot or any specific framework. Detect stack first.

If no route pattern reference matches, use a fallback search:

```text
rg -n "route|router|controller|handler|server|http|api|endpoint|websocket|graphql|mutation|query"
rg -n "GET|POST|PUT|PATCH|DELETE|/api/|/v1/|/v2/"
```

Also search tests, API clients, generated OpenAPI files, frontend callers, and route registries.

## Accuracy Rules

- Record facts confirmed from code, configs, schemas, tests, or runtime output.
- Do not invent business behavior. Mark uncertain items as `Unverified`.
- Distinguish DB/entity fields from DTO fields and final serialized response fields.
- Distinguish full API responses from incremental WebSocket/event payloads.
- Document both happy path and failure/timeout/partial-success behavior.
- If verification cannot run, write what was attempted and the blocker.

## Final Response

When done, summarize:

- endpoint docs created
- endpoint docs updated
- interface behavior changes found
- open questions or unverified areas
- commands run and blockers

Use the selected output language for this summary.
