#!/usr/bin/env bash
# -----------------------------------------------------------------------------
# 一键将 UED Agent 资源安装到 Cursor 默认目录（macOS / Linux）
#
# 用法:
#   ./scripts/install-to-cursor.sh
#   ./scripts/install-to-cursor.sh --dry-run
#   ./scripts/install-to-cursor.sh --knowledge /path/to/your/project
#
# 行为:
#   - 复制 agents/ued-expert.md -> ~/.cursor/agents/
#   - 复制 skills/<每个子目录>   -> ~/.cursor/skills/
#   - 若指定 --knowledge <DIR>，则复制 knowledge/* -> <DIR>/knowledge/
#
# 作者: zhi.qu
# -----------------------------------------------------------------------------

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

DRY_RUN=0
KNOWLEDGE_TARGET=""

usage() {
  sed -n '1,20p' "$0" | tail -n +2
  exit 0
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --dry-run) DRY_RUN=1; shift ;;
    --knowledge)
      KNOWLEDGE_TARGET="${2:-}"
      if [[ -z "$KNOWLEDGE_TARGET" ]]; then echo "错误: --knowledge 需要路径参数"; exit 1; fi
      shift 2
      ;;
    -h|--help) usage ;;
    *) echo "未知参数: $1"; usage ;;
  esac
done

CURSOR_AGENTS="${HOME}/.cursor/agents"
CURSOR_SKILLS="${HOME}/.cursor/skills"

run() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[dry-run] $*"
  else
    eval "$@"
  fi
}

echo "仓库根目录: ${REPO_ROOT}"
echo "目标 agents: ${CURSOR_AGENTS}"
echo "目标 skills: ${CURSOR_SKILLS}"

if [[ ! -f "${REPO_ROOT}/agents/ued-expert.md" ]]; then
  echo "错误: 未找到 ${REPO_ROOT}/agents/ued-expert.md"
  exit 1
fi

run "mkdir -p \"${CURSOR_AGENTS}\" \"${CURSOR_SKILLS}\""
run "cp -f \"${REPO_ROOT}/agents/ued-expert.md\" \"${CURSOR_AGENTS}/\""

shopt -s nullglob
for skill_dir in "${REPO_ROOT}/skills"/*/; do
  [[ -d "$skill_dir" ]] || continue
  name="$(basename "$skill_dir")"
  echo "安装技能: ${name}"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[dry-run] rm -rf \"${CURSOR_SKILLS}/${name}\" && cp -a \"${skill_dir}\" \"${CURSOR_SKILLS}/\""
  else
    rm -rf "${CURSOR_SKILLS:?}/${name}"
    cp -a "${skill_dir}" "${CURSOR_SKILLS}/"
  fi
done

if [[ -n "$KNOWLEDGE_TARGET" ]]; then
  if [[ ! -d "$KNOWLEDGE_TARGET" ]]; then
    echo "错误: 知识库目标目录不存在: $KNOWLEDGE_TARGET"
    exit 1
  fi
  dest="${KNOWLEDGE_TARGET%/}/knowledge"
  echo "复制 knowledge -> ${dest}"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[dry-run] mkdir -p \"${dest}\" && cp -a \"${REPO_ROOT}/knowledge/.\" \"${dest}/\""
  else
    mkdir -p "${dest}"
    cp -a "${REPO_ROOT}/knowledge/." "${dest}/"
  fi
fi

echo "完成。请重启 Cursor 或新开窗口以使 agents/skills 生效。"
