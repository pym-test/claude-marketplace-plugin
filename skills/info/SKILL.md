---
name: Plugin Info
description: User-invoked skill for showing detailed information about a specific Claude Code plugin. Triggered by /marketplace:info command with a plugin-id argument.
argument-hint: "<plugin-id>"
allowed-tools: Read
version: 0.1.0
---

# 플러그인 상세 정보

지정된 플러그인의 상세 정보를 레지스트리에서 조회하여 출력합니다.

## 조회 절차

1. `$CLAUDE_PLUGIN_ROOT/data/registry.json` 을 Read 도구로 로드합니다.
2. 인자로 전달된 `plugin-id`와 일치하는 플러그인을 찾습니다.
3. 찾지 못하면 유사한 이름의 플러그인을 추천합니다.

## 상세 정보 출력 형식

```markdown
## [Plugin Name] v1.0.0

**ID**: plugin-id
**작성자**: Author Name
**카테고리**: category
**평점**: ⭐ 4.8 / 5.0
**다운로드**: 1,200회

### 설명
플러그인의 상세 설명...

### 태그
`tag1` `tag2` `tag3`

### 설치
\`\`\`
/marketplace:install plugin-id
\`\`\`

### 저장소
https://github.com/...
```

## 플러그인 ID가 없는 경우

인자 없이 호출되면 전체 플러그인 목록을 보여주고 조회할 플러그인 ID를 입력하도록 안내합니다.
