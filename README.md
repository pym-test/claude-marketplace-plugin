# Claude Code 플러그인 마켓플레이스

Claude Code 플러그인을 검색, 설치, 관리하는 플러그인입니다.

## 기능

- 키워드/카테고리로 플러그인 검색
- 플러그인 상세 정보 조회
- 설치된 플러그인 목록 관리
- AI 기반 플러그인 추천
- 세션 시작 시 업데이트 알림

## 슬래시 커맨드

| 커맨드 | 설명 | 예시 |
|--------|------|------|
| `/marketplace:search [키워드]` | 플러그인 검색 | `/marketplace:search testing` |
| `/marketplace:install <id>` | 플러그인 설치 안내 | `/marketplace:install code-review` |
| `/marketplace:list` | 설치된 플러그인 목록 | `/marketplace:list` |
| `/marketplace:info <id>` | 플러그인 상세 정보 | `/marketplace:info security-scan` |

## 자동 활성화 스킬

다음 상황에서 자동으로 활성화됩니다:

- **Marketplace Knowledge**: "어떤 플러그인 있어?", "플러그인 추천해줘" 등
- **Plugin Management**: "플러그인 관리", "플러그인 업데이트" 등

## 에이전트

- **plugin-recommender**: 프로젝트 컨텍스트를 분석해 적합한 플러그인을 자동 추천합니다.

## 훅

- **SessionStart**: 세션 시작 시 설치된 플러그인의 업데이트 가능 여부를 확인합니다.

## 설치

```bash
# 전역 설치
cp -r marketplace ~/.claude/plugins/marketplace

# 프로젝트 로컬 설치
cp -r marketplace .claude/plugins/marketplace
```

## 플러그인 레지스트리 업데이트

`data/registry.json` 파일을 편집해 플러그인을 추가하거나 수정할 수 있습니다.

### 새 플러그인 추가 형식

```json
{
  "id": "my-plugin",
  "name": "My Plugin",
  "description": "플러그인 설명",
  "version": "1.0.0",
  "author": "Author Name",
  "category": "category",
  "tags": ["tag1", "tag2"],
  "installCommand": "cc plugin install my-plugin",
  "rating": 4.0,
  "downloads": 0
}
```

## 플러그인 구조

```
marketplace/
├── .claude-plugin/
│   └── plugin.json
├── agents/
│   └── plugin-recommender.md
├── data/
│   └── registry.json
├── hooks/
│   ├── hooks.json
│   └── scripts/
│       └── check-updates.sh
└── skills/
    ├── marketplace-knowledge/
    ├── plugin-management/
    ├── search/
    ├── install/
    ├── list/
    └── info/
```
