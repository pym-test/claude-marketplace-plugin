---
name: Marketplace Knowledge
description: This skill should be used when the user asks about "Claude Code 플러그인", "마켓플레이스", "어떤 플러그인이 있어", "플러그인 추천", "플러그인 목록", "available plugins", "plugin marketplace", or asks what plugins are available for Claude Code.
version: 0.1.0
---

# Claude Code 플러그인 마켓플레이스

Claude Code 플러그인 마켓플레이스는 개발자들이 Claude Code의 기능을 확장하는 플러그인을 검색, 설치, 관리할 수 있는 도구입니다.

## 마켓플레이스 개요

마켓플레이스는 `data/registry.json`에 플러그인 레지스트리를 JSON 형식으로 저장합니다. 각 플러그인 항목에는 다음 정보가 포함됩니다:

- `id`: 고유 플러그인 식별자 (kebab-case)
- `name`: 표시 이름
- `description`: 기능 설명
- `version`: 현재 버전 (semver)
- `author`: 제작자
- `category`: 분류 카테고리
- `tags`: 검색 태그 배열
- `installCommand`: 설치 명령어
- `rating`: 평점 (0-5)
- `downloads`: 다운로드 수

## 플러그인 카테고리

레지스트리에서 지원하는 카테고리 목록:

| 카테고리 | 설명 |
|---|---|
| `development` | 개발 도구 및 플러그인 개발 지원 |
| `code-quality` | 코드 품질 검사, 리뷰 |
| `testing` | 테스트 실행 및 분석 |
| `version-control` | Git, PR, 버전 관리 |
| `database` | DB 마이그레이션, 쿼리 |
| `documentation` | API 문서, 가이드 생성 |
| `security` | 보안 스캔, 취약점 분석 |
| `devops` | Docker, CI/CD, 배포 |

## 레지스트리 파일 읽기

레지스트리 데이터를 읽으려면 `data/registry.json` 파일을 Read 도구로 로드합니다. 검색이나 필터링 시에는 해당 파일을 파싱해 관련 플러그인을 찾습니다.

## 사용 가능한 슬래시 커맨드

사용자에게 다음 슬래시 커맨드를 안내합니다:

- `/marketplace:search [키워드]` - 플러그인 검색
- `/marketplace:install [plugin-id]` - 플러그인 설치
- `/marketplace:list` - 설치된 플러그인 목록
- `/marketplace:info [plugin-id]` - 플러그인 상세 정보

## 추가 리소스

- **`references/plugin-categories.md`** - 카테고리별 상세 플러그인 목록
