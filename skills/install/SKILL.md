---
name: Install Plugin
description: User-invoked skill for installing a Claude Code plugin from the marketplace. Triggered by /marketplace:install command with a plugin-id argument.
argument-hint: "<plugin-id>"
allowed-tools: Read, Write, Bash
version: 0.1.0
---

# 플러그인 설치

레지스트리에서 지정된 플러그인 정보를 확인하고 설치 안내를 제공합니다.

## 설치 절차

1. `$CLAUDE_PLUGIN_ROOT/data/registry.json` 을 Read 도구로 로드합니다.
2. 인자로 전달된 `plugin-id`를 레지스트리에서 검색합니다.
3. 플러그인을 찾지 못하면 유사한 이름의 플러그인을 제안합니다.
4. 플러그인을 찾으면 설치 정보를 표시합니다.

## 설치 정보 출력 형식

```
## 플러그인 설치: [Plugin Name]

**버전**: v1.0.0
**작성자**: Author Name
**카테고리**: category
**설명**: 플러그인 설명

### 설치 방법

현재 Claude Code는 자동 플러그인 설치를 지원하지 않습니다.
다음 방법으로 수동 설치하세요:

1. 플러그인 소스를 다운로드합니다.
2. `~/.claude/plugins/[plugin-id]/` 디렉토리에 복사합니다.
3. Claude Code를 재시작합니다.

### 로컬 프로젝트에만 설치하려면:

`.claude/plugins/[plugin-id]/` 디렉토리에 복사하세요.
```

## 플러그인 ID를 모르는 경우

인자가 없거나 잘못된 경우 `/marketplace:search` 사용을 안내합니다.
