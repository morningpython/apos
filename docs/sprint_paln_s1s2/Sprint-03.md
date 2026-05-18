# Sprint-03 Plan

> **시즌**: Season 2  
> **스프린트 기간**: 2026-05-18 ~ 2026-05-31 (2주)  
> **작성일**: 2026-05-17  
> **목표**: Health/Finance/Learning 레이어를 실제 실행 루프로 전환하고, 이후 제품화의 기준이 될 아키텍처 인덱스를 고정한다.

---

## 1. 스프린트 목표

Sprint-03의 핵심은 문서를 읽는 시스템에서 실제로 기록하고 실행하는 시스템으로 한 단계 넘어가는 것이다. Season 2의 출발점으로서 Health, Finance, Learning의 실행 기록 구조를 만들고, 14개 Kickoff 문서 체계를 수용할 수 있도록 아키텍처 인덱스를 정의한다.

---

## 2. 포함된 Epics

- **EPIC-S2-01 실행 루프 정착**: Health, Finance, Learning을 기록 가능한 운영 루프로 전환
- **EPIC-S2-02 아키텍처 기준선 수립**: Kickoff 문서 체계와 문서 간 참조 구조를 명확히 정의
- **EPIC-S2-03 운영 가시성 강화**: Weekly Report와 스프린트 문서가 동일한 지표 언어를 사용하도록 정렬

---

## 3. 포함된 Stories

### Story S03-001

**Description**  
As a system owner, I want to add a weekly health execution log template, so that health routines become measurable instead of aspirational.

**Acceptance Criteria**
- `Health-Plan.md` 또는 연결 문서에 주간 실행 기록 표가 추가된다.
- 운동, 수면, 에너지 점수, 회복 항목이 최소 1주차 예시와 함께 정의된다.
- Weekly Report에서 재사용 가능한 건강 KPI 필드가 1개 이상 연결된다.

### Story S03-002

**Description**  
As a finance operator, I want to create a month-end review template and first review draft, so that financial decisions are guided by evidence.

**Acceptance Criteria**
- 월말 리뷰 템플릿이 생성된다.
- 총수입, 총지출, 저축률, 예상치 못한 지출 회고 항목이 포함된다.
- 첫 리뷰 초안이 최소 1회분 작성된다.

### Story S03-003

**Description**  
As a learning operator, I want to start an input-summary-application log, so that learning is connected to visible outputs.

**Acceptance Criteria**
- 학습 입력원 최소 2건이 기록된다.
- 각 입력원에 대해 5줄 이내 요약이 작성된다.
- 실제 적용 사례 1건 이상이 연결된다.

### Story S03-004

**Description**  
As a chief architect, I want to create an Architecture Index for the Season 2 kickoff set, so that future docs and implementation stories share a single source of truth.

**Acceptance Criteria**
- Architecture Index 문서가 생성된다.
- Kickoff 문서 14종의 이름, 목적, 선후관계, 산출물 연결이 표로 정리된다.
- Sprint-04 이후 문서와의 참조 규칙이 정의된다.

---

## 4. TDD 전략 (Red-Green-Refactor)

### Red
- 실행 기록 템플릿이 없거나, 있어도 실제 예시 데이터가 비어 있으면 실패로 간주한다.
- Architecture Index 없이 개별 문서가 고립되어 있으면 실패로 간주한다.
- Weekly Report와 레이어 문서가 서로 다른 지표명을 사용하면 실패로 간주한다.

### Green
- Story별 Acceptance Criteria를 충족하는 문서 초안과 예시 데이터가 존재한다.
- 실행 기록이 최소 1회분 이상 작성된다.
- Architecture Index가 이후 스프린트 참조 문서로 기능한다.

### Refactor
- 문서 용어를 `Goal / KPI / Evidence / Review` 중심으로 통일한다.
- 중복 표를 통합하고, 레이어 문서에서 공통 템플릿 링크를 참조하게 만든다.
- Weekly Report와 Sprint Plan 사이의 교차 참조를 추가한다.

### 테스트 레벨
- **Unit**: 템플릿 항목 완비 여부, 필드 누락 점검
- **Integration**: Layer 문서 ↔ Weekly Report ↔ Sprint Plan 연결 검증
- **E2E**: 1주 실행 기록 입력 후 주간 회고까지 문서 흐름이 끊기지 않는지 확인

### 커버리지 목표
- Story Acceptance Criteria 100% 충족
- KPI 연결 Story의 필드 누락 0건
- 실행 예시가 없는 템플릿 0건

---

## 5. 브랜치 전략

- 스프린트 브랜치: `sprint/03`
- Story 커밋 규칙:
  - `feat: [S03-001] add health execution log template`
  - `feat: [S03-002] add finance month-end review draft`
  - `feat: [S03-003] start learning application log`
  - `feat: [S03-004] create architecture index`
- Dev 브랜치는 사용하지 않는다.
- Story 단위 커밋 후 Sprint 브랜치에서 통합 검토한다.

---

## 6. PR 전략

- Sprint 종료 시 `sprint/03 -> main` PR 1건 생성
- PR 본문 필수 항목:
  - Sprint Goal 달성 여부
  - Story별 Acceptance Criteria 체크리스트
  - 추가/수정 문서 목록
  - 다음 Sprint 리스크 인계 사항
- PR 병합 전 Weekly Report 업데이트 여부를 확인한다.

---

## 7. 리스크 및 대응

- **리스크**: 템플릿만 생성되고 실제 기록이 비어 있을 수 있음  
  **대응**: 모든 Story에 예시 데이터 1회분을 강제한다.
- **리스크**: Architecture Index가 추상 문서로 끝날 수 있음  
  **대응**: Sprint-04 Story가 반드시 이 인덱스를 참조하도록 의존성을 명시한다.
- **리스크**: 지표 이름이 레이어별로 달라져 추적성이 깨질 수 있음  
  **대응**: KPI 필드명 사전을 Sprint-03 산출물에 포함한다.