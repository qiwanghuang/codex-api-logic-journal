# Node.js / TypeScript Route Patterns

Search patterns:

```text
app.get(
app.post(
app.put(
app.patch(
app.delete(
router.get(
router.post(
fastify.get(
fastify.post(
server.route(
@Controller(
@Get(
@Post(
export async function GET
export async function POST
```

Common frameworks:

- Express
- Koa
- Fastify
- NestJS
- Hono
- Next.js API routes and route handlers
- Remix loaders/actions

Trace pattern:

```text
Route/Controller -> Handler/Service -> Data access/client/event -> Response mapper
```

Also inspect middleware, schema validators, Zod/Joi/Yup schemas, OpenAPI generators, and frontend API clients.
