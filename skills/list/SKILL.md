---
name: List Installed Plugins
description: User-invoked skill for listing all installed Claude Code plugins. Triggered by /marketplace:list command.
allowed-tools: Bash, Glob
version: 0.1.0
---

# 설치된 플러그인 목록

설치된 Claude Code 플러그인을 찾아 목록으로 출력합니다.

## 검색 절차

다음 두 위치에서 플러그인을 검색합니다:

1. **전역 플러그인**: `~/.claude/plugins/*/`
2. **로컬 플러그인**: `./.claude/plugins/*/` (현재 프로젝트)

각 디렉토리에서 `.claude-plugin/plugin.json` 파일이 있는 항목을 플러그인으로 간주합니다.

## 출력 형식

```
## 설치된 플러그인

### 전역 플러그인 (~/.claude/plugins/)

| 이름 | 버전 | 설명 |
|------|------|------|
| plugin-name | v1.0.0 | 설명 |

### 로컬 플러그인 (./.claude/plugins/)

| 이름 | 버전 | 설명 |
|------|------|------|
| plugin-name | v0.5.0 | 설명 |

---
총 N개 플러그인 설치됨
```

## 플러그인이 없는 경우

플러그인이 없으면 마켓플레이스 검색을 안내합니다:

```
설치된 플러그인이 없습니다.
/marketplace:search 로 원하는 플러그인을 찾아보세요.
```

## plugin.json 파싱

각 플러그인의 `plugin.json`에서 다음 필드를 추출합니다:
- `name`
- `version`
- `description`
