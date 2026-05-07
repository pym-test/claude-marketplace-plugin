---
name: Plugin Management
description: This skill should be used when the user asks to "플러그인 관리", "플러그인 활성화", "플러그인 비활성화", "플러그인 업데이트", "플러그인 삭제", "manage plugins", "enable plugin", "disable plugin", "update plugin", or asks how to manage their installed Claude Code plugins.
version: 0.1.0
---

# 플러그인 관리 가이드

Claude Code 플러그인의 설치, 활성화, 비활성화, 업데이트, 삭제를 관리하는 방법을 안내합니다.

## 플러그인 설치

플러그인을 설치하려면 `/marketplace:install [plugin-id]` 명령어를 사용합니다.

설치 과정:
1. 레지스트리에서 플러그인 정보 확인
2. `~/.claude/plugins/` 디렉토리에 다운로드
3. Claude Code 재시작 후 활성화 확인

## 플러그인 목록 확인

현재 설치된 플러그인 목록은 `/marketplace:list` 로 확인합니다.

Claude Code 설치 플러그인 위치:
- `~/.claude/plugins/` - 전역 플러그인 (모든 프로젝트)
- `./.claude/plugins/` - 프로젝트 로컬 플러그인

## 플러그인 활성화/비활성화

Claude Code 설정 파일(`~/.claude/settings.json`)에서 플러그인 활성화 상태를 관리합니다:

```json
{
  "plugins": {
    "plugin-name": {
      "enabled": true
    }
  }
}
```

## 플러그인 업데이트

레지스트리에서 최신 버전을 확인한 후 재설치합니다:

1. `/marketplace:info [plugin-id]` 로 최신 버전 확인
2. 기존 버전 제거 후 새 버전 설치

## 플러그인 삭제

설치된 플러그인 디렉토리를 제거합니다:
- 전역: `~/.claude/plugins/[plugin-id]` 삭제
- 로컬: `./.claude/plugins/[plugin-id]` 삭제

## 문제 해결

**플러그인이 로드되지 않는 경우:**
- `~/.claude/plugins/[plugin-id]/.claude-plugin/plugin.json` 존재 확인
- Claude Code 재시작
- 디버그 모드: `claude --debug` 로 로딩 오류 확인

**버전 충돌:**
- 플러그인 간 의존성 충돌 시 최신 버전 우선 사용
- `/marketplace:info` 로 호환성 확인
