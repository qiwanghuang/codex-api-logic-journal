# Codex API Logic Journal

Project-level Codex workflow for keeping API logic documentation aligned with code changes.

This repository contains:

- `api-logic-journal/`: the Codex skill. This directory is copied as-is from the local skill source.
- `project-hooks/.codex/`: an optional project-level Codex hook template.

The hook is project-scoped. It is not a global hook and does not affect other repositories.

## What It Does

After a Codex turn stops, the project hook asks Codex to run one more API documentation check:

1. Review the files changed in the current turn.
2. Decide whether the change affects externally callable API behavior.
3. If affected, use the `api-logic-journal` skill to create or update endpoint docs under `docs/api-logic/`.
4. If not affected, briefly explain why no API documentation update is needed.

The hook does not perform the business analysis itself. It only returns a Codex continuation prompt using the official `Stop` hook `decision: "block"` behavior.

## Progressive Skill Design

The skill uses progressive loading to reduce token usage:

- `SKILL.md` contains only the core workflow and selection rules.
- Stack detection, route patterns, change rules, and document templates live under `references/`.
- Codex should load only the reference file needed for the detected stack and selected output language.
- Endpoint templates are loaded only after Codex confirms that a document must be created or updated.

## Language Support

The skill supports Chinese and English endpoint documents.

Language is selected in this order:

1. Explicit user request.
2. Current user message language.
3. Existing endpoint document language, when updating a document.
4. Dominant project documentation language, such as `AGENTS.md`, `README`, `docs/`, or existing `docs/api-logic/` files.
5. English when no language signal is available.

For Chinese projects, the skill uses `references/endpoint-doc-template.zh-CN.md`.

## Install the Skill

Copy the skill directory into your Codex skills directory:

```bash
mkdir -p ~/.codex/skills
cp -R api-logic-journal ~/.codex/skills/api-logic-journal
```

Restart Codex if needed so it reloads available skills.

## Enable the Project Hook

Copy the hook template into the repository that should enforce API documentation checks:

```bash
cp -R project-hooks/.codex /path/to/your/repo/.codex
```

Then open that repository in Codex and review/trust the hook with:

```text
/hooks
```

Codex requires trust review for non-managed project hooks. This is expected.

## Runtime Requirements

- Codex hooks must be enabled.
- The repository should be a Git worktree, because the hook resolves paths from `git rev-parse --show-toplevel`.
- macOS/Linux use `/bin/sh`.
- Windows uses PowerShell through `commandWindows`.
- The hook does not require Python and does not send external notifications.
- The bundled hook prompt asks Codex to prefer Chinese unless the user or existing document asks for English.

## Why Project-Level Hooks

The skill can be installed globally, but the hook should be enabled only in repositories that need this workflow. Keeping the hook in `<repo>/.codex/hooks.json` avoids affecting unrelated projects.

## Notes

Current Codex hook handlers run through `type: "command"`. This template uses the command only as a small prompt launcher. The API impact decision remains model-driven through the `api-logic-journal` skill.
