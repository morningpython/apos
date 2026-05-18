# Sprint-06 Plan

> **시즌**: Season 2  
> **스프린트 기간**: 2026-06-29 ~ 2026-07-12 (2주)  
> **작성일**: 2026-05-17  
> **목표**: Web/API MVP를 실제 사용 가능한 흐름으로 연결하고, 모바일 확장 및 회귀 테스트 전략까지 포함한 Season 2 마감 조건을 확정한다.

---

## 1. 스프린트 목표

Sprint-06의 목적은 Season 2를 ‘설계 완료’가 아니라 ‘구현 착수 준비 완료’ 상태로 마무리하는 것이다. Web/API 첫 사용자 흐름, 모바일 캡처 전략, 회귀 테스트 전략을 하나의 릴리즈 후보 관점으로 연결한다.

---

## 2. 포함된 Epics

- **EPIC-S2-10 MVP User Flow Integration**: Web/API 첫 가치 흐름을 연결
- **EPIC-S2-11 Mobile Capture Strategy**: 모바일 입력/동기화 관점의 초기 범위 확정
- **EPIC-S2-12 Regression Readiness**: Sprint 종료 후에도 품질을 유지할 테스트/릴리즈 기준 정의

---

## 3. 포함된 Stories

### Story S06-001

**Description**  
As a product owner, I want to finalize the first MVP user flow across web and API, so that the team can start implementation with a validated slice.

**Acceptance Criteria**
- 핵심 사용자 흐름 1개가 시작부터 종료까지 정의된다.
- Web 화면, API 엔드포인트, 데이터 저장 구조가 하나의 흐름으로 연결된다.
- 성공/실패 상태와 복구 경로가 문서화된다.

### Story S06-002

**Description**  
As a mobile lead, I want to define an iOS/Android capture strategy, so that mobile scope is intentionally staged instead of vaguely postponed.

**Acceptance Criteria**
- 모바일 우선 입력 시나리오 2개 이상이 정의된다.
- iOS/Android 공통 범위와 플랫폼 특화 범위가 구분된다.
- Sprint-07 이후 모바일 Story 후보가 생성된다.

### Story S06-003

**Description**  
As a QA lead, I want to define a regression test baseline, so that changes after Season 2 can be validated consistently.

**Acceptance Criteria**
- 회귀 테스트 범위가 문서화된다.
- 최소 Unit/Integration/E2E 대표 시나리오가 각 1개 이상 정의된다.
- 릴리즈 전 확인해야 할 품질 게이트가 명시된다.

### Story S06-004

**Description**  
As a release manager, I want to define the Season 2 closeout checklist and PR rubric, so that the transition from planning to implementation is auditable.

**Acceptance Criteria**
- Season 2 종료 체크리스트가 작성된다.
- Sprint PR 공통 템플릿이 정의된다.
- Decision Log, Issue Log, Weekly Report, Sprint Report 연결 규칙이 정리된다.

---

## 4. TDD 전략 (Red-Green-Refactor)

### Red
- MVP 사용자 흐름이 화면/API/데이터 중 하나라도 빠지면 실패다.
- 모바일 범위가 vague 상태면 실패다.
- 품질 게이트 없이 구현으로 넘어가면 실패다.

### Green
- 첫 사용자 흐름이 문서만으로도 구현 가능한 수준으로 정의된다.
- 모바일 입력 흐름과 향후 Backlog가 분리되어 정리된다.
- 회귀 테스트 기준이 다음 시즌의 기본 품질 계약이 된다.

### Refactor
- 중복된 PR/체크리스트 항목을 공통 템플릿으로 수렴한다.
- 모바일과 Web의 공통 도메인 언어를 정리한다.
- Season 2 산출물 전체를 하나의 실행 흐름으로 재배치한다.

### 테스트 레벨
- **Unit**: 핵심 도메인 규칙과 입력 검증
- **Integration**: Web ↔ API ↔ Persistence 첫 흐름
- **E2E**: MVP 대표 사용자 여정 1개

### 커버리지 목표
- 품질 게이트 문서화 100%
- 대표 회귀 시나리오 최소 3개
- 모바일 전략 Story 후보 최소 2개

---

## 5. 브랜치 전략

- 스프린트 브랜치: `sprint/06`
- Story 커밋 규칙:
  - `feat: [S06-001] finalize mvp user flow`
  - `feat: [S06-002] define mobile capture strategy`
  - `test: [S06-003] define regression baseline`
  - `chore: [S06-004] add season 2 closeout checklist`
- Sprint 단위 PR 전까지는 Story 커밋 히스토리를 유지한다.
- Dev 브랜치는 만들지 않는다.

---

## 6. PR 전략

- `sprint/06 -> main` PR 1건 생성
- PR 본문 필수 항목:
  - MVP 사용자 흐름 링크
  - 모바일 범위 확정 메모
  - 회귀 테스트 게이트
  - 다음 시즌 착수 조건
- PR 병합 전 Season 2 Summary와 Meeting Log 업데이트를 확인한다.

---

## 7. 리스크 및 대응

- **리스크**: 모바일 범위가 과도하게 커져 MVP 집중력이 떨어질 수 있음  
  **대응**: 캡처 중심 입력 시나리오로만 제한하고, 실행은 후속 시즌으로 분리한다.
- **리스크**: 품질 게이트가 선언적 문서에 머물 수 있음  
  **대응**: 각 게이트에 검증 책임자와 통과 기준을 함께 적는다.
- **리스크**: Sprint 종료 산출물이 많아져 마감 리뷰가 느려질 수 있음  
  **대응**: Summary, PR 템플릿, 체크리스트를 하나의 Closeout 묶음으로 통합한다.