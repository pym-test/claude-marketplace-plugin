#!/bin/bash
# 세션 시작 시 설치된 플러그인의 업데이트 가능 여부를 확인하고 알림을 제공합니다.
# 요구사항: bash, jq — 없으면 조용히 종료 (Windows 등 비호환 환경 포함)
set -euo pipefail

# bash가 아닌 환경이나 BASH_VERSION이 없으면 종료
if [ -z "${BASH_VERSION:-}" ]; then
  exit 0
fi

REGISTRY_FILE="$CLAUDE_PLUGIN_ROOT/data/registry.json"
PLUGINS_DIR="$HOME/.claude/plugins"

# 레지스트리 파일이 없으면 조용히 종료
if [ ! -f "$REGISTRY_FILE" ]; then
  exit 0
fi

# jq가 없으면 조용히 종료
if ! command -v jq &>/dev/null; then
  exit 0
fi

updates_available=()

# 전역 플러그인 디렉토리 탐색
if [ -d "$PLUGINS_DIR" ]; then
  for plugin_dir in "$PLUGINS_DIR"/*/; do
    manifest="$plugin_dir/.claude-plugin/plugin.json"
    if [ ! -f "$manifest" ]; then
      continue
    fi

    plugin_id=$(jq -r '.name // empty' "$manifest" 2>/dev/null || true)
    installed_version=$(jq -r '.version // empty' "$manifest" 2>/dev/null || true)

    if [ -z "$plugin_id" ] || [ -z "$installed_version" ]; then
      continue
    fi

    # 레지스트리에서 최신 버전 확인
    latest_version=$(jq -r --arg id "$plugin_id" \
      '.plugins[] | select(.id == $id) | .version // empty' \
      "$REGISTRY_FILE" 2>/dev/null || true)

    if [ -n "$latest_version" ] && [ "$latest_version" != "$installed_version" ]; then
      updates_available+=("$plugin_id: $installed_version → $latest_version")
    fi
  done
fi

# 업데이트가 있으면 시스템 메시지 출력
if [ ${#updates_available[@]} -gt 0 ]; then
  update_list=$(printf '%s\n' "${updates_available[@]}" | sed 's/^/  - /')
  cat <<EOF
{
  "systemMessage": "📦 마켓플레이스: 업데이트 가능한 플러그인이 있습니다:\n${update_list}\n자세한 정보는 /marketplace:list 를 실행하세요."
}
EOF
fi

exit 0
