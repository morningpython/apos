# Sprint-04 Plan

> **시즌**: Season 2  
> **스프린트 기간**: 2026-06-01 ~ 2026-06-14 (2주)  
> **작성일**: 2026-05-17  
> **목표**: 운영 데이터를 제품 설계 자산으로 승격시키고, KPI/Architecture/Workflow를 TypeScript 구현 착수 직전 수준으로 정렬한다.

---

## 1. 스프린트 목표

Sprint-04의 목적은 Season 2의 문서 자산을 제품 설계 언어로 전환하는 것이다. KPI 체계, 아키텍처 킥오프 세트, SRS/도메인/API 초안을 연결해 실제 구현 착수 전 의사결정 비용을 줄인다.

---

## 2. 포함된 Epics

- **EPIC-S2-04 KPI 운영체계 구축**: Weekly Report와 Sprint 판단에 사용하는 지표를 표준화
- **EPIC-S2-05 기술 설계 킥오프**: TypeScript 기반 제품 구현 전 필요한 아키텍처·SRS·API·DB 초안 작성
- **EPIC-S2-06 실행 거버넌스 강화**: Decision Log, Issue Log, Evidence 흐름을 문서 체계 안에 연결

---

## 3. 포함된 Stories

### Story S04-001

**Description**  
As a product manager, I want to define a KPI dashboard schema, so that weekly and sprint reviews can be driven by consistent metrics.

**Acceptance Criteria**
- KPI 7개 이상이 정의된다.
- 각 KPI에 정의, 산식, 입력 위치, 리뷰 주기가 포함된다.
- Weekly Report에서 KPI를 바로 입력할 수 있는 위치가 명시된다.

### Story S04-002

**Description**  
As a solution architect, I want to draft the core kickoff set covering Executive Summary, Roadmap Phases, Business Model, and Tech Architecture, so that the product scope is stable before code starts.

**Acceptance Criteria**
- 4개 핵심 킥오프 문서 초안이 존재한다.
- 각 문서에 목적, 범위, 비범위, 다음 의존 Story가 정의된다.
- Architecture Index에서 각 문서 링크가 연결된다.

### Story S04-003

**Description**  
As a backend lead, I want to define domain, API, and data schema stories, so that implementation can begin with bounded contexts instead of ad hoc files.

**Acceptance Criteria**
- 도메인 엔티티 목록과 책임이 정의된다.
- API 초안에 최소 5개 엔드포인트 후보가 존재한다.
- DB 스키마 초안에 핵심 테이블/컬렉션과 관계가 정의된다.

### Story S04-004

**Description**  
As a governance owner, I want to establish decision and issue logging templates, so that design changes are traceable across sprints.

**Acceptance Criteria**
- Decision Log 템플릿이 생성된다.
- Issue Log 템플릿이 생성된다.
- Sprint-04 이후 설계 변경사항을 어디에 기록할지 규칙이 문서화된다.

---

## 4. TDD 전략 (Red-Green-Refactor)

### Red
- KPI가 정의되어 있어도 입력 위치가 없으면 실패다.
- API/DB 초안이 도메인 용어와 연결되지 않으면 실패다.
- 킥오프 문서가 존재하더라도 범위/비범위가 없으면 실패다.

### Green
- KPI → Weekly Report → Sprint Review 흐름이 한 번에 읽힌다.
- Executive Summary, Roadmap, Business Model, Tech Architecture가 서로 모순 없이 연결된다.
- API/DB 초안이 최소 1개 사용자 흐름을 완전하게 설명한다.

### Refactor
- 문서 간 중복 정의를 제거하고, 단일 참조 문서로 이동한다.
- 엔티티/용어명을 TypeScript 코드 네이밍을 염두에 두고 일관화한다.
- KPI와 Story 우선순위 간 관계를 명시한다.

### 테스트 레벨
- **Unit**: KPI 필드, API 표, 도메인 엔티티 정의 누락 검토
- **Integration**: Business Model ↔ Tech Architecture ↔ API Spec 연결 확인
- **E2E**: 핵심 사용자 흐름 1개를 문서만으로 처음부터 끝까지 설명 가능한지 검증

### 커버리지 목표
- 핵심 킥오프 문서 4종 초안 작성률 100%
- API 후보 엔드포인트 최소 5개
- KPI 정의와 리뷰 주기 연결률 100%

---

## 5. 브랜치 전략

- 스프린트 브랜치: `sprint/04`
- Story 커밋 규칙:
  - `feat: [S04-001] define KPI dashboard schema`
  - `feat: [S04-002] draft season 2 kickoff docs`
  - `feat: [S04-003] define domain api db stories`
  - `feat: [S04-004] add decision issue log templates`
- Dev 브랜치 없이 Sprint 브랜치에서 Story 단위로 커밋한다.
- Story 완료 후 스쿼시하지 않고 Story 단위 히스토리를 유지한다.

---

## 6. PR 전략

- `sprint/04 -> main` PR 1건 생성
- PR 검토 체크리스트:
  - KPI 정의와 입력 위치 확인
  - 도메인/API/DB 초안 간 용어 일치 확인
  - 거버넌스 로그 템플릿 생성 확인
- PR 본문에 다음 Sprint의 구현 착수 readiness를 명시한다.

---

## 7. 리스크 및 대응

- **리스크**: 문서가 너무 추상적으로 남아 실제 구현 진입 장벽이 유지될 수 있음  
  **대응**: Story S04-003에서 도메인, API, DB를 하나의 사용자 흐름으로 연결한다.
- **리스크**: KPI가 많아져 운영 부담이 커질 수 있음  
  **대응**: 7개 내외 핵심 KPI만 남기고 나머지는 후속 Backlog로 보낸다.
- **리스크**: 거버넌스 문서가 회의용으로만 남을 수 있음  
  **대응**: Sprint-05 PR 템플릿이 반드시 Decision/Issue Log를 참조하도록 설계한다.