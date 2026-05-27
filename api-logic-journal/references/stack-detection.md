# Stack Detection

Detect the likely project stack before scanning endpoints.

| Evidence | Stack / Ecosystem |
| --- | --- |
| `pom.xml`, `build.gradle`, `settings.gradle` | Java or Kotlin |
| `package.json`, `pnpm-lock.yaml`, `yarn.lock` | Node.js or TypeScript |
| `pyproject.toml`, `requirements.txt`, `setup.py` | Python |
| `go.mod` | Go |
| `*.csproj`, `*.sln`, `Program.cs` | .NET |
| `composer.json` | PHP |
| `Gemfile` | Ruby |
| `Cargo.toml` | Rust |
| `openapi.yaml`, `swagger.json` | Generated or contract-first API |
| `proto/*.proto` | gRPC |
| `schema.graphql`, `*.graphql` | GraphQL |

After detection, read the matching route pattern reference:

- Java/Kotlin: `route-patterns-java.md`
- Node/TypeScript: `route-patterns-node.md`
- Python: `route-patterns-python.md`
- Go: `route-patterns-go.md`
- .NET: `route-patterns-dotnet.md`
- PHP: `route-patterns-php.md`
- Ruby: `route-patterns-ruby.md`
- Rust: `route-patterns-rust.md`

When multiple stacks exist, inspect the changed files first and load only relevant references.

If stack detection is ambiguous, search for route-like patterns and API clients before asking the user.
