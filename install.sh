#!/usr/bin/env bash
# AIGC START
# 将 frontend-backend-collaboration-skill 安装到各 Agent 全局 skills 目录
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILL_NAME="frontend-backend-collaboration-skill"
SRC="${REPO_ROOT}/skills/${SKILL_NAME}"

if [[ ! -f "${SRC}/SKILL.md" ]]; then
  echo "错误: 未找到 ${SRC}/SKILL.md" >&2
  exit 1
fi

install_one() {
  local dest="$1"
  mkdir -p "$(dirname "${dest}")"
  rm -rf "${dest}"
  cp -R "${SRC}" "${dest}"
  echo "  ✓ ${dest}"
}

echo "安装 ${SKILL_NAME} ..."

TARGETS=(
  "${HOME}/.cursor/skills/${SKILL_NAME}"
  "${HOME}/.claude/skills/${SKILL_NAME}"
  "${HOME}/.codex/skills/${SKILL_NAME}"
  "${HOME}/.agents/skills/${SKILL_NAME}"
)

for t in "${TARGETS[@]}"; do
  install_one "${t}"
done

# Gemini（目录存在或可创建时安装）
GEMINI_SKILLS="${HOME}/.gemini/skills/${SKILL_NAME}"
if [[ -d "${HOME}/.gemini" ]] || mkdir -p "${HOME}/.gemini/skills" 2>/dev/null; then
  install_one "${GEMINI_SKILLS}"
fi

# 仓库内 Cursor 项目级同步
CURSOR_PROJECT="${REPO_ROOT}/.cursor/skills/${SKILL_NAME}"
install_one "${CURSOR_PROJECT}"

# 仓库根 SKILL.md（便于 Git / 部分 Agent 从根加载）
cp "${SRC}/SKILL.md" "${REPO_ROOT}/SKILL.md"
echo "  ✓ ${REPO_ROOT}/SKILL.md (根入口同步)"

echo ""
echo "安装完成。支持平台: Cursor, Claude Code, Codex, OpenAgents, Gemini(若目录可用)"
echo "显式调用: frontend-backend-collaboration-skill 或 前后端协同开发"
# AIGC END
