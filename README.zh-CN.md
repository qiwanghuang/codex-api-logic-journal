# Codex API Logic Journal

这是一个用于维护接口逻辑文档的 Codex 项目级工作流。

本项目包含：

- `api-logic-journal/`：Codex skill，直接从本地 skill 原样拷贝过来。
- `project-hooks/.codex/`：可选的项目级 Codex hook 模板。

这个 hook 是项目级的，不是全局 hook，不会影响其他仓库。

## 功能说明

当 Codex 一轮任务准备结束时，项目 hook 会让 Codex 继续执行一次接口文档检查：

1. 回顾本轮修改过的文件。
2. 判断变更是否影响对外接口行为。
3. 如果影响接口行为，使用 `api-logic-journal` skill，在 `docs/api-logic/` 下创建或更新接口文档。
4. 如果不影响接口行为，在最终回复中简要说明无需更新接口文档的原因。

hook 本身不做业务判断，只通过官方 `Stop` hook 的 `decision: "block"` 机制返回一段 continuation prompt，让 Codex 继续完成检查。

## 渐进式 Skill 设计

skill 使用渐进式加载来减少 token 消耗：

- `SKILL.md` 只保留核心流程和选择规则。
- 技术栈识别、路由模式、变更判断规则、文档模板都放在 `references/` 下。
- Codex 只需要读取当前技术栈和当前输出语言对应的 reference。
- 只有确认需要创建或更新接口文档后，才读取对应语言的接口文档模板。

## 语言支持

skill 支持中文和英文接口文档。

语言判断顺序如下：

1. 用户明确指定的语言。
2. 当前用户消息使用的语言。
3. 更新已有接口文档时，沿用已有文档语言。
4. 项目文档的主语言，例如 `AGENTS.md`、`README`、`docs/` 或已有 `docs/api-logic/` 文件。
5. 如果没有任何语言信号，默认使用英文。

中文项目会使用 `references/endpoint-doc-template.zh-CN.md`。

## 安装 Skill

将 skill 目录复制到 Codex skills 目录：

```bash
mkdir -p ~/.codex/skills
cp -R api-logic-journal ~/.codex/skills/api-logic-journal
```

如有需要，重启 Codex，让 Codex 重新加载可用 skills。

## 启用项目级 Hook

将 hook 模板复制到需要启用接口文档检查的仓库：

```bash
cp -R project-hooks/.codex /path/to/your/repo/.codex
```

然后在 Codex 中打开该仓库，通过以下命令审核并信任 hook：

```text
/hooks
```

Codex 对非 managed 的项目级 hooks 会要求信任审核，这是正常的安全机制。

## 运行要求

- Codex hooks 功能需要开启。
- 仓库应是 Git worktree，因为 hook 会通过 `git rev-parse --show-toplevel` 定位仓库根目录。
- macOS/Linux 使用 `/bin/sh`。
- Windows 通过 `commandWindows` 使用 PowerShell。
- hook 不依赖 Python，也不会发送外部通知。
- 内置 hook prompt 会要求 Codex 优先使用中文，除非用户或已有文档明确要求英文。

## 为什么使用项目级 Hook

skill 可以全局安装，但 hook 不应该全局启用。只有需要接口文档自查的项目才应该放置 `<repo>/.codex/hooks.json`，这样不会干扰其他项目。

## 说明

当前 Codex hooks 真正运行的是 `type: "command"` handler。本项目的 command 只作为很薄的 prompt launcher 使用，真正的接口影响判断仍由模型结合 `api-logic-journal` skill 完成。
