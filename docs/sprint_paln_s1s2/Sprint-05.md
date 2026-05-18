# Sprint-05 Plan

> **시즌**: Season 2  
> **스프린트 기간**: 2026-06-15 ~ 2026-06-28 (2주)  
> **작성일**: 2026-05-17  
> **목표**: TypeScript 구현 기반을 세우고, Web/API 중심 MVP 착수에 필요한 최소 개발 토대를 문서와 스캐폴드 관점에서 정의한다.

---

## 1. 스프린트 목표

Sprint-05는 Season 2의 첫 구현 지향 스프린트다. TypeScript 워크스페이스, 도메인 모듈 경계, API 애플리케이션 셸, Web UX 정보구조를 동시에 최소 단위로 맞춘다.

---

## 2. 포함된 Epics

- **EPIC-S2-07 TypeScript Product Foundation**: workspace, package 경계, 공통 타입 전략 수립
- **EPIC-S2-08 API/Application Shell**: 서비스 진입점과 도메인 계층 구조 정의
- **EPIC-S2-09 Web Experience Foundation**: Web 정보구조, 주요 플로우, 상태 정의

---

## 3. 포함된 Stories

### Story S05-001

**Description**  
As a technical lead, I want to define a TypeScript workspace and package boundary plan, so that future implementation can scale without architectural rewrites.

**Acceptance Criteria**
- 패키지/앱 경계 초안이 정의된다.
- 공통 타입, 도메인 모델, 인프라 레이어 구분 원칙이 문서화된다.
- 빌드/테스트/린트 기본 전략이 포함된다.

### Story S05-002

**Description**  
As a backend lead, I want to draft the API application shell and core domain flow, so that the MVP backend can start from a validated structure.

**Acceptance Criteria**
- 애플리케이션 진입점과 계층 구조가 정의된다.
- 핵심 유스케이스 2개 이상이 sequence 수준으로 기술된다.
- 인증, 저장, 조회 흐름의 책임 분리가 명시된다.

### Story S05-003

**Description**  
As a frontend lead, I want to define the web information architecture and first three screens, so that the product can move from documents to visible interaction flows.

**Acceptance Criteria**
- Web 정보구조가 사이트맵 또는 화면 맵 형태로 작성된다.
- 첫 3개 화면의 목적, 입력, 출력, 상태가 정의된다.
- Sprint-06 E2E 시나리오의 시작점이 연결된다.

### Story S05-004

**Description**  
As a QA lead, I want to define the initial unit and integration test matrix, so that TDD can start before code volume grows.

**Acceptance Criteria**
- Unit/Integration/E2E 테스트 매트릭스가 작성된다.
- 우선 테스트 대상 유스케이스 3개가 선정된다.
- 커버리지 목표와 실패 기준이 정의된다.

---

## 4. TDD 전략 (Red-Green-Refactor)

### Red
- 워크스페이스 구조가 정의되지 않은 상태에서 코드를 작성하려 하면 실패다.
- 화면 정의와 API 유스케이스가 분리되어 있으면 실패다.
- 테스트 매트릭스 없이 구현이 시작되면 실패다.

### Green
- TypeScript 경계, API 셸, Web 화면 정의가 같은 사용자 흐름을 설명한다.
- 테스트 매트릭스가 Story와 1:1 또는 1:N으로 연결된다.
- 코드 착수 직전 필요한 설계 빈칸이 대부분 제거된다.

### Refactor
- 패키지 경계와 폴더 구조 중복 정의를 제거한다.
- 도메인 언어를 화면/백엔드/테스트 문서에서 동일하게 사용한다.
- 테스트 우선순위를 MVP 핵심 흐름 중심으로 다시 압축한다.

### 테스트 레벨
- **Unit**: 도메인 규칙, 계산 로직, 입력 검증
- **Integration**: API 유스케이스와 저장 계층 상호작용
- **E2E**: 첫 3개 화면의 핵심 사용자 흐름

### 커버리지 목표
- MVP 핵심 유스케이스 Unit 테스트 우선 정의율 100%
- Web/API 첫 흐름 Integration 시나리오 2개 이상
- E2E 후보 1개 이상 명시

---

## 5. 브랜치 전략

- 스프린트 브랜치: `sprint/05`
- Story 커밋 규칙:
  - `feat: [S05-001] define typescript workspace boundaries`
  - `feat: [S05-002] draft api shell and domain flow`
  - `feat: [S05-003] define web information architecture`
  - `test: [S05-004] add initial test matrix`
- Dev 브랜치 미사용 원칙을 유지한다.
- Story별 커밋은 리뷰 가능한 최소 단위로 분리한다.

---

## 6. PR 전략

- `sprint/05 -> main` PR 1건 생성
- PR 본문 필수 항목:
  - MVP 사용자 흐름 1개 요약
  - 워크스페이스 구조 결정 사항
  - 테스트 매트릭스와 구현 착수 범위
- PR 검토 시 설계 과잉 여부를 함께 점검한다.

---

## 7. 리스크 및 대응

- **리스크**: 문서 설계가 실제 코드 착수보다 과도하게 커질 수 있음  
  **대응**: MVP 핵심 유스케이스 2개와 화면 3개에만 범위를 제한한다.
- **리스크**: Web/API 설계가 분리되면 추후 재작업이 커질 수 있음  
  **대응**: Story S05-002와 S05-003을 동일한 사용자 흐름으로 묶어 검토한다.
- **리스크**: 테스트 전략이 선언에만 머무를 수 있음  
  **대응**: Story S05-004에서 구체적 실패 기준을 명시한다.