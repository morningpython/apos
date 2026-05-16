# APOS - ALAN Personal Operating System

> **버전**: 1.0.0  
> **최초 생성**: 2026-03-01  
> **최종 수정**: 2026-03-01

---

## 1. 시스템 개요

**APOS(ALAN Personal Operating System)**는 인생 전 영역을 운영체계처럼 관리하는 통합 프롬프트·문서·워크플로우 세트입니다.

### 핵심 목표
- **정체성·비전·건강·커리어·재정·창작·관계·학습** 등 모든 영역을 일관된 방식으로 구조화
- 자동화 가능한 프롬프트와 문서 템플릿으로 운영
- 실행 가능한 Sprint 기반 워크플로우 제공

---

## 2. 핵심 구성요소

| 구성요소 | 설명 |
|---------|------|
| **Life Core** | 비전, 가치, 장기 로드맵, 정체성 맵 |
| **Operating Layers** | Productivity, Career, Health, Relationships, Finance, Creativity, Learning, Reflection |
| **Prompt Modules** | 각 레이어별 표준 프롬프트 (Life OS Architect, Sprint Planner 등) |
| **Execution Engine** | Sprint Planner, Kanban Board, Project Board, Runner 자동화 |
| **Governance** | Agent Meeting Log, Decision Log, Issue Log, Privacy & Data Policy |
| **Metrics** | KPI 대시보드, Velocity/Progress 지표, Health/Wellness 지표 |

---

## 3. 폴더 구조

```
apos/
├── docs/
│   ├── APOS-Overview.md          ← 이 파일
│   ├── life-core/
│   │   └── Vision.md             ← 10/5/1년 비전
│   ├── layers/
│   │   ├── productivity/
│   │   │   └── Life-OS.md        ← 개인 운영체계
│   │   └── career/
│   │       └── Career-Roadmap.md ← 커리어 로드맵
│   ├── boards/
│   │   └── Project-Kanban-Board.md ← Kanban 보드
│   ├── Sprint-Plan/
│   │   └── Sprint-01.md          ← 첫 스프린트
│   ├── meetings/
│   │   └── Agent-Meeting-Log.md  ← 회의록
│   ├── governance/
│   │   └── Privacy-Policy.md     ← 프라이버시 정책
│   ├── reviews/                  ← 분기별 리뷰
│   └── reports/                  ← 주간/월간 리포트
├── prompts/
│   ├── LifeOS-Architect.prompt.md
│   ├── Sprint-Planner.prompt.md
│   └── Agent-Meeting-Log.prompt.md
├── runner/
│   └── start-runner.bat
└── apos_conv.md
```

---

## 4. 워크플로우

### 4.1 초기화
1. `docs/APOS-Overview.md` 생성
2. Life Core 작성 (`docs/life-core/Vision.md`)
3. Layer별 기본 문서 자동 생성

### 4.2 분기별 리듬
- 매 분기: Life Audit 실행 → `docs/reviews/Quarterly-Review.md`에 기록

### 4.3 스프린트 운영
1. Sprint Planner로 스프린트 문서 생성 → `docs/Sprint-Plan/Sprint-XX.md`
2. Kanban 보드 초기화 → `docs/boards/Project-Kanban-Board.md`
3. 개발/실행 단계는 Runner로 시뮬레이션

### 4.4 회고와 업데이트
- 스프린트 종료 시 Kanban/Project Board 업데이트
- Agent Meeting Log에 회의록 append

### 4.5 자동 리포트
- 주간/월간 KPI 리포트 → `docs/reports/`에 저장

---

## 5. 사용법

1. **비전 작성**: `docs/life-core/Vision.md`에 10년/5년/1년 비전 입력
2. **Life OS 설정**: `docs/layers/productivity/Life-OS.md`에 개인 운영체계 설계
3. **스프린트 시작**: `prompts/Sprint-Planner.prompt.md` 프롬프트 실행
4. **보드 관리**: `docs/boards/Project-Kanban-Board.md`에서 진행 상황 추적
5. **회의록**: 중요 결정 시 `docs/meetings/Agent-Meeting-Log.md`에 기록

---

## 6. 성공 지표

| 지표 | 목표 |
|------|------|
| 문서화 완성도 | 핵심 문서 14종 + Layer 문서 80% 이상 |
| 실행 빈도 | 주간 스프린트·회의록 실행률 90% |
| 진행 가시성 | Kanban 보드 Story 상태 실시간 반영률 95% |
| 개인 성과 | 목표 대비 달성률(분기별) 70% 이상 |
| 정성 지표 | 회고 만족도 4/5 이상 |

---

*APOS는 지속적으로 개선됩니다. 매 분기 시스템 리뷰를 통해 구조와 프롬프트를 업데이트하세요.*
