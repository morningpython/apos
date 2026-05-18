# Architecture Index — Season 2

> **목적**: Season 2 이후 생성되는 모든 설계/기획 문서의 단일 참조 지점(Single Source of Truth).  
> **작성일**: 2026-05-18  
> **연결 스프린트**: Sprint-03 (S03-004), Sprint-04 이후 지속 업데이트  
> **관리 원칙**: 문서가 생성되거나 경로가 변경될 때마다 이 인덱스를 먼저 업데이트한다.

---

## 1. Kickoff 문서 체계 (14종)

> **선후관계 기호**: A → B = A 문서가 B 문서의 선행 조건  
> **Sprint 컬럼**: 문서가 처음 확정/생성되는 Sprint  
> **산출물 상태**: 초안(Draft) / 확정(Stable) / 운영(Active)

| # | 문서 이름 | 목적 | 경로 | 선행 문서 | 후행 문서 | Sprint | 상태 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| D01 | Vision | 프로젝트 전체 방향성과 핵심 가치 정의 | `docs/life-core/Vision.md` | — | D02, D03 | S01 | Stable |
| D02 | APOS Overview | 시스템 전체 아키텍처 개요 및 레이어 정의 | `docs/APOS-Overview.md` | D01 | D04~D07 | S01 | Stable |
| D03 | Privacy Policy | 데이터 처리 및 개인정보 거버넌스 원칙 | `docs/governance/Privacy-Policy.md` | D01 | D08, D14 | S01 | Stable |
| D04 | Life OS | 개인 운영 체계(productivity) 레이어 설계 | `docs/layers/productivity/Life-OS.md` | D02 | D05~D07 | S01 | Stable |
| D05 | Health Plan | 건강 레이어 전략, 루틴, 실행 기록 구조 | `docs/layers/health/Health-Plan.md` | D04 | D11 | S02 | Active |
| D06 | Finance Plan | 재무 레이어 전략, 예산, 월말 리뷰 구조 | `docs/layers/finance/Finance-Plan.md` | D04 | D12 | S02 | Active |
| D07 | Learning Roadmap | 학습 레이어 전략, 커리큘럼, 루프 구조 | `docs/layers/learning/Learning-Roadmap.md` | D04 | D13 | S02 | Active |
| D08 | Career Roadmap | 커리어 레이어 전략, 마일스톤, 기술 스택 | `docs/layers/career/Career-Roadmap.md` | D01, D03 | D09 | S01 | Stable |
| D09 | Project Kanban Board | 전체 작업 흐름 시각화 및 스프린트 상태 관리 | `docs/boards/Project-Kanban-Board.md` | D08 | D10 | S01 | Active |
| D10 | Sprint Plans (S01~) | 스프린트별 에픽/스토리/TDD/브랜치/PR 정의 | `docs/sprint_paln_s1s2/Sprint-NN.md` | D09 | D11~D13 | S01~ | Active |
| D11 | Health Execution Log | 주간 건강 실행 기록 및 KPI 추적 | `docs/layers/health/Health-Plan.md#섹션8` | D05, D10 | D14 | S03 | Active |
| D12 | Finance Monthly Review | 월말 재무 집계, 저축률, 예상치 못한 지출 회고 | `docs/layers/finance/Finance-Monthly-Review.md` | D06, D10 | D14 | S03 | Active |
| D13 | Learning Log | 학습 입력-요약-적용 사례 기록 | `docs/layers/learning/Learning-Log.md` | D07, D10 | D14 | S03 | Active |
| D14 | Weekly Report | 주간 KPI 통합 보고 (Health/Finance/Learning/Career 연결) | `docs/reports/Weekly-Report-YYYY-WXX.md` | D11, D12, D13 | D09 | S01~ | Active |

---

## 2. 문서 간 참조 다이어그램

```
Vision (D01)
  └── APOS Overview (D02) ──────────────────────────────┐
  │     └── Life OS (D04)                               │
  │           ├── Health Plan (D05) → Health Log (D11) ─┤
  │           ├── Finance Plan (D06) → Finance Review (D12) ─┤
  │           └── Learning Roadmap (D07) → Learning Log (D13) ─┤
  └── Career Roadmap (D08)                              │
        └── Kanban Board (D09)                          │
              └── Sprint Plans (D10) ──────────────────►│
                                                        ▼
                                              Weekly Report (D14)
                                                        │
                                                  (피드백 루프)
                                                        │
                                              Kanban Board (D09)
```

---

## 3. Sprint-04 이후 참조 규칙

### 3.1 신규 문서 추가 규칙

새 문서를 생성할 때:

1. **먼저 이 인덱스(`ARCHITECTURE-INDEX.md`)에 행을 추가**한다.
2. 문서 번호는 `D01` 기준 순번으로 부여하되, 카테고리별 클러스터를 유지한다.
3. 선행 문서가 없으면 `—`로 표기하지 않고, `D01(Vision)` 또는 `D02(APOS Overview)`를 기본 선행으로 설정한다.
4. 상태는 항상 `Draft → Stable → Active` 순서로 전환한다.

### 3.2 Sprint-04 예정 문서 (예고)

| 예정 문서 | 연결 Epic | 예정 Sprint | 선행 조건 |
| --- | --- | --- | --- |
| KPI Schema | EPIC-S2-03 | S04 | D11, D12, D13 |
| Domain Model | EPIC-S2-04 | S04 | D02 |
| API Skeleton | EPIC-S2-04 | S05 | Domain Model |
| DB Schema | EPIC-S2-04 | S05 | Domain Model |
| Test Matrix | EPIC-S2-05 | S05 | API Skeleton |
| Season 2 Closeout | EPIC-S2-06 | S06 | D14, Test Matrix |

### 3.3 KPI 용어 사전 (지표명 통일)

> 이 용어를 모든 레이어 문서, 주간 보고서, 스프린트 계획에서 동일하게 사용한다.

| KPI 필드명 | 설명 | 단위 | 수집 문서 |
| --- | --- | --- | --- |
| `health.exercise_count` | 주간 운동 횟수 | 회 | Health-Plan.md §8 |
| `health.sleep_avg` | 주간 수면 시간 평균 | 시간 | Health-Plan.md §8 |
| `health.energy_avg` | 주간 에너지 점수 평균 | /10 | Health-Plan.md §8 |
| `finance.savings_rate` | 월 저축률 | % | Finance-Monthly-Review.md |
| `finance.unexpected_expense` | 월 예상치 못한 지출 | 원 | Finance-Monthly-Review.md |
| `learning.log_count` | 월 학습 기록 건수 | 건 | Learning-Log.md |
| `learning.application_count` | 월 실제 적용 사례 건수 | 건 | Learning-Log.md |
| `career.milestone_progress` | 커리어 마일스톤 진행률 | % | Career-Roadmap.md |
| `sprint.story_completion_rate` | 스프린트 스토리 완료율 | % | Sprint-NN.md |

---

## 4. 변경 이력

| 날짜 | 변경 내용 | Sprint |
| --- | --- | --- |
| 2026-05-18 | 초안 생성 — D01~D14 Kickoff 문서 체계 정의 | S03-004 |
