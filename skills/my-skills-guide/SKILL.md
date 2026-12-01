---
name: my-skills-guide
description: 사용자가 설치해 둔 스킬 모음(my-claude-skills)의 한국어 사용 안내서. "스킬 사용법", "무슨 스킬 있어", "뭐 쓸 수 있어", "어떤 스킬 써야 해", "스킬 목록", "스킬 가이드" 같은 질문, 또는 어떤 스킬을 골라야 할지 헷갈려 할 때 사용한다. Use when the user asks which skills are installed, how to use them, or which one fits a task.
---

# 내 스킬 사용 안내서

사용자가 GitHub 저장소 `my-claude-skills`로 관리하는 스킬 9개의 사용법이다.
사용자는 한국어로 안내받기를 원하므로, 아래 내용을 바탕으로 **한국어로, 짧고 쉽게** 답한다.

## 답하는 방법

1. 먼저 지금 세션에 실제로 설치된 스킬을 확인한다. 세션에서 사용할 수 있는 스킬 목록, 또는 `~/.claude/skills/` 폴더를 본다.
   아래 표에 있지만 설치되지 않은 스킬은 "현재 설치 안 됨"이라고 표시한다. 없는 스킬을 있다고 말하지 않는다.
2. 사용자가 전체 목록을 물으면 → "스킬 한눈에 보기" 표와 "직접 불러야 하는 경우"를 보여준다.
3. 사용자가 특정 작업을 말하면 → "상황별 선택" 표에서 맞는 스킬 하나를 추천하고, 그대로 따라 말할 수 있는 예시 문장 1~2개를 준다.
4. 질문받지 않은 설치·업데이트 방법까지 길게 늘어놓지 않는다.

## 스킬 한눈에 보기

| 스킬 | 하는 일 | 이렇게 말하면 됨 |
|---|---|---|
| find-skills | 필요한 스킬을 검색하고 설치 | "엑셀 자동화 스킬 있나 찾아줘" |
| skill-creator | 나만의 스킬 만들기, 고치기, 성능 평가 | "주간 보고서 쓰는 스킬 만들어줘" |
| grilling | 계획이나 아이디어를 질문 공세로 철저히 검증 | "grill me", "이 계획 철저히 검증해줘" |
| markitdown | PDF, Word, Excel, PPT 등을 Markdown 텍스트로 변환 | "이 PDF를 마크다운으로 바꿔줘" |
| claude-design | 덱, 프로토타입, 포스터, 화면 시안 같은 HTML 디자인 결과물 | "신제품 소개 덱 디자인해줘" |
| hallmark | 실제로 쓸 웹사이트, 새 페이지 구현 ("AI 티 안 나는" 디자인) | "회사 소개 웹페이지 만들어줘" |
| ui-ux-pro-max | 스타일, 색 팔레트, 폰트 조합 검색 + 접근성, 반응형 UX 규칙 | "핀테크 앱에 맞는 색이랑 폰트 추천해줘" |
| emil-design-eng | 버튼, 팝오버, 애니메이션, 드래그 같은 인터랙션 완성도 다듬기 | "이 모달 애니메이션 자연스럽게 다듬어줘" |
| kr-insurance-startup-scout | 한국 손해보험사와 협업할 스타트업 발굴, 평가표 채점, PoC 초안이 담긴 보고서 | "자동차보험 보상 쪽 협업할 스타트업 찾아줘" |

## 상황별 선택

| 하고 싶은 일 | 쓸 스킬 |
|---|---|
| 발표 자료, 시안, 프로토타입, 포스터 | claude-design |
| 실제 서비스용 웹페이지, 랜딩 페이지 코드 | hallmark |
| 색, 폰트, 디자인 스타일을 고르기 전 자료 조사 | ui-ux-pro-max |
| 이미 만든 화면의 접근성, 반응형 점검 | ui-ux-pro-max |
| 만든 화면의 움직임, 손맛 개선 | emil-design-eng |
| 문서 파일 내용을 읽고 분석 | markitdown |
| 기획이나 설계를 실행 전에 검증 | grilling |
| 새로운 기능이 필요한데 스킬이 있는지 모를 때 | find-skills |
| 자주 하는 작업을 스킬로 저장 | skill-creator |
| 손보사 협업·PoC·투자 후보 스타트업 찾기와 평가 | kr-insurance-startup-scout |

여러 스킬을 함께 쓸 수도 있다. 예: ui-ux-pro-max로 색과 폰트를 정한 뒤 hallmark로 페이지를 만들고, emil-design-eng로 애니메이션을 다듬는다.

## 직접 불러야 하는 경우 (주의)

- **grilling**: 사용자가 검증을 원한다는 뜻이 분명해야 실행된다. 확실하게 쓰려면 "grill me" 또는 "철저히 검증해줘"라고 말한다.
  실행되면 질문을 묶음으로 던지고, 답을 들은 뒤 다음 질문으로 넘어간다. 모든 결정이 정리될 때까지 실행에 들어가지 않는다.
- **hallmark로 기존 화면 고치기, 점검하기**: 이름을 직접 말해야 한다.
  - 고치기: "hallmark로 `index.html` 리디자인해줘"
  - 점검만 하기: "hallmark로 `index.html` 점검해줘" (수정하지 않고 문제 목록만 받음)
- **디자인 스킬이 겹칠 때**: "랜딩 페이지 만들어줘"에는 claude-design과 hallmark가 모두 반응할 수 있다.
  원하는 쪽이 있으면 "hallmark로", "claude-design으로"처럼 이름을 붙인다.
- **hallmark의 색**: 매번 다른 테마를 고르는 방식이다. 네이비 같은 특정 색을 원하면 요청할 때 색을 지정한다.
  작업한 프로젝트 안에 `.hallmark/` 기록 폴더를 만든다.
- **kr-insurance-startup-scout**: 웹 검색으로 회사를 확인하므로 웹 검색이 되는 환경에서 써야 한다. 보고서의 규제 내용은 점검용이며 법률 자문이 아니다.
- **markitdown**: 처음 쓸 때 Python 패키지 `markitdown[all]` 설치가 필요하다. 스킬 안내에 따라 Claude가 설치한 뒤 변환한다.

## 설치, 업데이트 (물어볼 때만 안내)

- **노트북**: 저장소 폴더에서 `git pull`을 실행한 뒤 설치 스크립트를 다시 실행한다.
  - macOS / Linux: `bash install.sh`
  - Windows: `powershell -ExecutionPolicy Bypass -File .\install.ps1`
- **클라우드 세션**: 환경의 Setup script(`cloud-setup.sh` 내용)가 새 세션마다 자동으로 설치한다. 따로 할 일이 없다.
  클라우드에는 Anthropic의 skill-creator가 기본으로 있어서, 저장소의 skill-creator는 클라우드에서 설치하지 않는다.
- **특정 스킬만 빼고 설치**: `SKIP_SKILLS="hallmark markitdown" bash install.sh`
- **스킬 추가**: find-skills로 찾은 뒤 저장소의 `skills/` 폴더에 넣고, THIRD_PARTY_NOTICES.md에 출처를 적고 push한다.
  남이 만든 스킬은 SKILL.md와 스크립트를 먼저 읽어 보고 넣는다.

## 정리 기록 (사용자가 왜 없는지 물을 때)

- grill-me는 grilling을 호출하기만 하는 바로가기라서 grilling으로 교체했다.
- frontend-design은 hallmark, claude-design과 내용이 겹쳐서 제외했다.
- web-design-guidelines는 ui-ux-pro-max와 규칙이 겹쳐서 제외했다.
