# Sprint-02 Plan

> **스프린트 기간**: 2026-05-16 ~ 2026-05-29 (2주)  
> **생성일**: 2026-05-16  
> **목표**: APOS 템플릿 저장소를 실제 운영 가능한 문서 시스템으로 전환하고 추적 기반을 확보한다.

---

## 1. Executive Intent

Sprint-02의 목적은 템플릿만 존재하는 핵심 문서를 실제 내용으로 채우고, 이후 감사를 가능하게 할 최소 운영 기반(Git, README, Logs 규칙)을 만드는 것이다.

---

## 2. Sprint Goal

`Vision`, `Life-OS`, `Career-Roadmap`을 실사용 문서로 전환하고, 추적성 강화를 위한 운영 기반을 구축한다.

---

## 3. Sprint Backlog

| Story# | Description | 포인트 | 상태 | 담당 |
|--------|-------------|--------|------|------|
| S02-001 | As a system owner, I want to complete Vision.md so that all future planning is anchored to a concrete direction. | 3 | ✅ Done | ALAN |
| S02-002 | As a system owner, I want to complete core values and identity map so that decision criteria become explicit. | 2 | ✅ Done | ALAN |
| S02-003 | As a system owner, I want to operationalize Life-OS routines so that weekly execution becomes repeatable. | 3 | ✅ Done | ALAN |
| S02-004 | As a system owner, I want to complete Career Roadmap As-Is and short-term goals so that career planning drives backlog choices. | 3 | ✅ Done | ALAN |
| S02-005 | As a DevOps owner, I want Git/README/Runner Logs conventions so that progress becomes auditable. | 5 | ✅ Done | ALAN |
| S02-006 | As a system owner, I want a Health layer draft so that physical sustainability becomes part of APOS operations. | 3 | ✅ Done | ALAN |
| S02-007 | As a system owner, I want a Finance layer draft so that monthly money review can be operationalized. | 3 | ✅ Done | ALAN |
| S02-008 | As a system owner, I want a Learning layer draft so that learning can be tracked as an execution loop. | 3 | ✅ Done | ALAN |

총 Story Points: 25

---

## 4. Acceptance Criteria

### S02-001

- `docs/life-core/Vision.md`의 10년/5년/1년 비전이 모두 작성된다.
- 우선순위 Top 10이 작성된다.
- placeholder 문장이 제거된다.

### S02-002

- 핵심 가치 5개 이상이 채워진다.
- 정체성 맵 항목이 모두 채워진다.
- 세상에 주는 가치 문장이 작성된다.

### S02-003

- `Life-OS.md`의 모닝/이브닝 루틴에 실제 시간대가 들어간다.
- 주간 리뷰 규칙이 실행 가능한 수준으로 작성된다.
- 실행 기록 위치가 정의된다.

### S02-004

- As-Is 표가 모두 채워진다.
- 단기 목표 최소 3개가 작성된다.
- 스킬 로드맵 현재/목표 항목이 채워진다.

### S02-005

- Git 저장소 초기화 또는 운영 방침 문서화가 완료된다.
- 루트 `README.md`가 생성된다.
- `runner/logs/` 정책이 정의된다.

---

## 5. TDD Plan

이 Sprint는 문서 중심 Sprint이므로 전통적 단위 테스트 대신 다음의 문서형 TDD를 적용한다.

### Red

- 빈 placeholder, 공란 표, 누락된 운영 규칙을 실패 상태로 본다.

### Green

- 각 Acceptance Criteria가 문서상 충족되면 통과로 본다.

### Refactor

- 중복 표현 제거
- 섹션 간 링크 정리
- 보드/스프린트/리포트 간 용어 통일

---

## 6. Branch 전략

Git이 준비되면 다음 전략을 적용한다.

| Story | Branch |
|------|--------|
| S02-001 | `feature/sprint-02/s02-001-vision-complete` |
| S02-002 | `feature/sprint-02/s02-002-identity-values` |
| S02-003 | `feature/sprint-02/s02-003-life-os-operationalize` |
| S02-004 | `feature/sprint-02/s02-004-career-roadmap` |
| S02-005 | `chore/sprint-02/s02-005-auditability-foundation` |

---

## 7. Commit 단위 정의

| Commit Type | 기준 |
|-------------|------|
| `[APOS] feat:` | 새로운 문서/운영 규칙 추가 |
| `[APOS] update:` | 기존 문서 내용 확장 |
| `[APOS] chore:` | Git/README/logs/runner 정비 |
| `[APOS] review:` | Sprint 리뷰, 회고, 리포트 반영 |

예시:

- `[APOS] update: complete Vision 10y/5y/1y sections`
- `[APOS] update: define core values and identity map`
- `[APOS] chore: add root README and runner logs policy`

---

## 8. Definition of Done

- [ ] Story별 Acceptance Criteria 충족
- [ ] 관련 문서가 실제 내용으로 채워짐
- [ ] Kanban/Backlog 상태 반영
- [ ] Sprint 회고 및 Weekly Report에 결과 기록

---

## 9. Daily Execution Rhythm

| 주기 | 해야 할 일 |
|------|------------|
| 매일 시작 | Sprint-02 우선 Story 1개 선택 |
| 매일 종료 | 완료/미완료를 보드와 메모에 반영 |
| 매주 금요일 | Weekly Report 작성 |
| Sprint 종료일 | 회고 및 다음 Sprint 초안 작성 |

---

## 10. Risk Notes

- Git 미초기화 상태가 지속되면 실제 진척 증명이 어렵다.
- 핵심 문서 작성이 지연되면 Sprint-03 계획도 공중에 뜬다.
- 문서만 늘고 운영 리듬이 없으면 APOS는 다시 방치될 가능성이 높다.

---

## 11. Execution Update - 2026-05-16

### 완료 사항

- `Vision.md` 초안 작성 완료
- `Life-OS.md` 운영 루틴 구체화 완료
- `Career-Roadmap.md` As-Is/To-Be 초안 작성 완료
- 루트 `README.md`, `.gitignore`, `runner/logs/README.md` 추가 완료
- Git 저장소 `main` 브랜치로 초기화 완료
- Runner 로그 기록 기능 검증 완료
- Health, Finance, Learning 레이어 초안 작성 완료
- Sprint-02 다음 Story 기준 브랜치 생성 완료

### 생성된 Story 브랜치

| Story | Branch |
|------|--------|
| S02-006 | `feature/sprint-02/s02-006-health-layer` |
| S02-007 | `feature/sprint-02/s02-007-finance-layer` |
| S02-008 | `feature/sprint-02/s02-008-learning-layer` |

### 남은 확인 항목

- Sprint-02 종료 시 Weekly Report와 회고 작성
- Sprint-03 후보 중 우선 Story 확정