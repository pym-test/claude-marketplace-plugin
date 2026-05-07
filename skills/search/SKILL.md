---
name: Search Plugins
description: User-invoked skill for searching the Claude Code plugin marketplace. Triggered by /marketplace:search command with an optional keyword argument.
argument-hint: "[키워드 또는 카테고리]"
allowed-tools: Read
version: 0.1.0
---

# 플러그인 검색

`data/registry.json` 파일을 읽어 사용자의 검색어와 일치하는 플러그인 목록을 반환합니다.

## 검색 절차

1. `$CLAUDE_PLUGIN_ROOT/data/registry.json` 파일을 Read 도구로 로드합니다.
2. 검색어가 있으면 다음 필드에서 대소문자 무관 검색합니다:
   - `name`
   - `description`
   - `tags` 배열
   - `category`
3. 검색어가 없으면 전체 플러그인 목록을 반환합니다.

## 결과 출력 형식

결과는 다음 형식의 마크다운 테이블로 출력합니다:

```
## 검색 결과: "[검색어]" (N개 발견)

| 이름 | 버전 | 카테고리 | 평점 | 설명 |
|------|------|----------|------|------|
| **plugin-name** | v1.0.0 | category | ⭐ 4.8 | 한 줄 설명 |

### 설치하려면:
`/marketplace:install [plugin-id]`
```

검색 결과가 없으면 관련 카테고리를 제안합니다.
