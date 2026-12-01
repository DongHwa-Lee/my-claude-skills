# my-claude-skills

내가 쓰는 Claude Code 스킬 8개와 직접 만든 스킬 2개(한국어 사용 안내, 손보 협업 스타트업 발굴)를 한 곳에 모아 둔 저장소입니다.
노트북과 클라우드 세션(claude.ai/code) 어디서든 같은 스킬을 설치할 수 있습니다.

## 포함된 스킬

| 스킬 | 용도 |
|---|---|
| find-skills | 필요한 스킬을 검색하고 설치 |
| skill-creator | 새 스킬 만들기, 개선, 평가 |
| grilling | 계획과 설계를 질문으로 철저히 검증 ("grill me"라고 말하면 실행) |
| claude-design | 덱, 프로토타입, 포스터, 시안 같은 HTML 디자인 결과물 |
| markitdown | PDF, Office 문서 등을 Markdown으로 변환 |
| ui-ux-pro-max | 스타일, 팔레트, 폰트 데이터 검색 + 접근성, 반응형 UX 규칙 |
| hallmark | 실제 웹사이트, 새 페이지 구현 ("AI가 만든 티 안 나는" 디자인) |
| emil-design-eng | 인터랙션, 애니메이션 등 UI 완성도 다듬기 |
| my-skills-guide | 위 스킬들의 한국어 사용 안내 ("스킬 사용법 알려줘"라고 물으면 실행) |
| kr-insurance-startup-scout | 한국 손해보험사와 협업할 스타트업 발굴·평가 보고서 ("보상 쪽 협업할 스타트업 찾아줘") |

외부 스킬의 출처와 라이선스는 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)에 있습니다. 모두 MIT 또는 Apache-2.0입니다.
`my-skills-guide`와 `kr-insurance-startup-scout`는 이 저장소에서 직접 만든 스킬입니다. 스킬을 추가하거나 빼면 이 안내서도 함께 고쳐 주세요.

## 폴더 구조

```
my-claude-skills/
├── skills/                 # 외부 스킬 8개(각각 SKILL.md + 원본 LICENSE) + 직접 만든 스킬 2개
├── install.sh              # macOS / Linux / Git Bash용 설치 스크립트
├── install.ps1             # Windows PowerShell용 설치 스크립트
├── cloud-setup.sh          # 클라우드 환경 Setup script에 붙여넣을 내용
├── THIRD_PARTY_NOTICES.md  # 원본 출처, 커밋, 라이선스
└── README.md
```

## 1. 노트북에 설치 (노트북마다 한 번)

설치 위치는 `~/.claude/skills/`이고, Windows에서는 `C:\Users\<사용자>\.claude\skills\`입니다.
같은 이름의 스킬이 이미 있으면 새 버전으로 바꿉니다.

**macOS / Linux**
```bash
git clone https://github.com/DongHwa-Lee/my-claude-skills.git
cd my-claude-skills
bash install.sh
```

**Windows (PowerShell)**
```powershell
git clone https://github.com/DongHwa-Lee/my-claude-skills.git
cd my-claude-skills
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

설치한 뒤 Claude Code를 다시 시작하면 스킬이 적용됩니다.

**업데이트**: 저장소 폴더에서 `git pull`을 실행한 뒤 설치 스크립트를 다시 실행합니다.

## 2. 클라우드 세션에 적용 (계정당 한 번)

1. claude.ai/code에서 세션 제목 줄의 클라우드 환경 메뉴를 누르고 **Edit** → **Setup script**로 갑니다.
2. `cloud-setup.sh` 내용을 그대로 붙여넣습니다.
3. 저장하면 다음 새 세션부터 자동으로 설치됩니다.

클라우드 세션에는 Anthropic의 skill-creator가 기본으로 들어 있어서, `cloud-setup.sh`는 skill-creator를 건너뜁니다(`SKIP_SKILLS`).

> 클라우드 설정 스크립트는 **비공개 저장소를 받을 수 없습니다.** 반드시 공개(Public) 저장소로 만드세요.
> 설치가 실패해도 `exit 0` 때문에 세션 시작은 막히지 않습니다.

## 특정 스킬 빼고 설치

```bash
SKIP_SKILLS="hallmark markitdown" bash install.sh
```
Windows에서는 `$env:SKIP_SKILLS = 'hallmark markitdown'`을 먼저 설정한 뒤 install.ps1을 실행합니다.

## 정리 기록 (중복 제거)

| 제외한 스킬 | 이유 |
|---|---|
| grill-me | 실제 기능 없이 `grilling`을 호출하기만 하는 바로가기라서 `grilling`으로 교체 |
| frontend-design | 디자인 방향, 템플릿 느낌 피하기 원칙이 hallmark, claude-design과 겹침 |
| web-design-guidelines | 접근성, 반응형, 폼, 성능 규칙이 ui-ux-pro-max와 겹침 |

## 스킬 추가 / 삭제

- **추가**: `skills/<스킬이름>/` 폴더(SKILL.md 포함)를 넣고, 원본 LICENSE도 함께 넣은 뒤 커밋하고 push합니다.
  THIRD_PARTY_NOTICES.md에도 한 줄 추가합니다.
- **삭제**: 저장소에서 폴더를 지우고 push합니다. 이미 설치된 노트북에서는 `~/.claude/skills/<스킬이름>`도 직접 지워야 합니다.
  설치 스크립트는 삭제까지 처리하지 않습니다.

## 보안 참고

스킬은 Claude와 같은 권한으로 동작합니다. `ui-ux-pro-max`, `skill-creator`, `markitdown`에는 Python 스크립트가 들어 있습니다.
외부에서 새 스킬을 받을 때는 SKILL.md와 스크립트를 먼저 읽어 보고 추가하세요.
