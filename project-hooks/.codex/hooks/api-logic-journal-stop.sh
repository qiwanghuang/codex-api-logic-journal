#!/bin/sh

INPUT=$(cat)

if printf '%s' "$INPUT" | grep -q '"stop_hook_active"[[:space:]]*:[[:space:]]*true'; then
  exit 0
fi

cat <<'JSON'
{
  "decision": "block",
  "reason": "请执行 api-logic-journal 的 Stop 检查流程，并优先使用中文输出：\n\n1. 回顾本次执行中所有文件变更；如果本次没有修改代码或文档，直接说明无需更新接口文档并结束。\n2. 判断是否影响对外接口行为，包括 HTTP Controller、路由、Handler、WebSocket、RPC、GraphQL、MQ 对外事件、Req/Res/DTO/schema、参数校验、响应字段、错误处理、权限、状态流转，以及会改变接口可见行为的 Service/Dao/Mapper/Repository 逻辑。\n3. 如果影响接口行为，使用 api-logic-journal 技能，在本项目 docs/api-logic/ 下创建或更新对应接口文档。除非用户明确要求英文或正在更新的旧文档本身是英文，否则接口文档、说明文字和最终回复都使用中文。\n4. 如果不影响接口行为，不创建文档，在最终回复中用中文简要说明无需更新接口文档的判断依据。\n5. 不要执行外部通知，不要依赖 Python，不要生成与接口逻辑文档无关的文件。"
}
JSON
